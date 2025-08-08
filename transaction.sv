class transaction;
  rand bit [7:0] addr;
  rand bit [15:0] data;
  rand bit [3:0] burst_len;

  // Constraint for address to be multiple of 4 (Each of 8bits * 4)
  constraint addr_align {
    addr % 4 == 0;
  }

  // Burst length should be in between 1 to 8
  constraint burst_len_range {
    burst_len inside {[1:8]};
  }

  // Considering there is a Wrap around for the address, only Max burst is not allowed (BurstLength is in the range of 1 to 8)
  constraint max_values {
    (addr == 255) -> (burst_len != 8);
    (burst_len == 8) -> (addr != 255); 
  }

  // Giving higher weight to burst length as 4
  constraint burst_len_weight {
    burst_len dist {[1:3] := 10, 4 := 50, [5:8] := 10};
  }

  // Displaying after randomizing
  function void display();
    $display("[%0t] Values after Randomization : addr = %0h, data = %0h, burst_len = %0d",$time, addr, data, burst_len);
  endfunction
endclass

module tb;
  transaction tr;

  initial begin
    // Constructing the object
    tr = new();
    repeat(15) begin
      // Checking for the success of the randomization using assert
      assert (tr.randomize()) begin 
         tr.display();
      end
      else $display("Randomization failed!");
    end
    tr = null;
  end
endmodule
