module digital_controlller_tb;
    
    reg reset,en;
    reg a,b;
    wire expected_output ;
    integer k;
    digitakl dut(.reset(reset),
                 .en(en),
                 .a(a),
                 .b(b),
                 .expected_output(expected_output)
    );

initial begin
    reset=1;
    en=0;
end

initial 
begin
    $monitor("expectd_output is -> %b" expected_output);
    #5 reset=0; en=1;
    for(k=0;k<4;k=k+1) begin
        {a,b}=k;
        #5;
    end
    #20 $finish;
end

endmodule
