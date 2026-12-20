module encoder_4to2_tb;

reg D0, D1, D2, D3;
wire Y0, Y1;
encoder_4to2 uut (
    .D0(D0),
    .D1(D1),
    .D2(D2),
    .D3(D3),
    .Y0(Y0),
    .Y1(Y1)
);
initial begin
    $dumpfile("encoder_4to2.vcd");
    $dumpvars(0, encoder_4to2_tb);

    // Test 1: D0 active
    D0 = 1; D1 = 0; D2 = 0; D3 = 0;
    #10;

    // Test 2: D1 active
    D0 = 0; D1 = 1; D2 = 0; D3 = 0;
    #10;

    // Test 3: D2 active
    D0 = 0; D1 = 0; D2 = 1; D3 = 0;
    #10;

    // Test 4: D3 active
    D0 = 0; D1 = 0; D2 = 0; D3 = 1;
    #10;

    // Test 5: No input active
    D0 = 0; D1 = 0; D2 = 0; D3 = 0;
    #10;

    $finish;

end

initial begin
    $monitor("Time=%0t | D3=%b D2=%b D1=%b D0=%b | Y1=%b Y0=%b",
    $time, D3, D2, D1, D0, Y1, Y0);

end

endmodule