module alu_pipeline (clk,
    rst,
    valid,
    a,
    b,
    opcode,
    result);
 input clk;
 input rst;
 output valid;
 input [7:0] a;
 input [7:0] b;
 input [2:0] opcode;
 output [7:0] result;

 wire _000_;
 wire _001_;
 wire _002_;
 wire _003_;
 wire _004_;
 wire _005_;
 wire _006_;
 wire _007_;
 wire _008_;
 wire _009_;
 wire _010_;
 wire _011_;
 wire _012_;
 wire _013_;
 wire _014_;
 wire _015_;
 wire _016_;
 wire _017_;
 wire _018_;
 wire _019_;
 wire _020_;
 wire _021_;
 wire _022_;
 wire _023_;
 wire _024_;
 wire _025_;
 wire _026_;
 wire _027_;
 wire _028_;
 wire _029_;
 wire _030_;
 wire _031_;
 wire _032_;
 wire _033_;
 wire _034_;
 wire _035_;
 wire _036_;
 wire _037_;
 wire _038_;
 wire _039_;
 wire _040_;
 wire _041_;
 wire _042_;
 wire _043_;
 wire _044_;
 wire _045_;
 wire _046_;
 wire _047_;
 wire _048_;
 wire _049_;
 wire _050_;
 wire _051_;
 wire _052_;
 wire _053_;
 wire _054_;
 wire _055_;
 wire _056_;
 wire _057_;
 wire _058_;
 wire _059_;
 wire _060_;
 wire _061_;
 wire _062_;
 wire _063_;
 wire _064_;
 wire _065_;
 wire _066_;
 wire _067_;
 wire _068_;
 wire _069_;
 wire _070_;
 wire _071_;
 wire _072_;
 wire _073_;
 wire _074_;
 wire _075_;
 wire _076_;
 wire _077_;
 wire _078_;
 wire _079_;
 wire _080_;
 wire _081_;
 wire _082_;
 wire _083_;
 wire _084_;
 wire _085_;
 wire _086_;
 wire _087_;
 wire _088_;
 wire _089_;
 wire _090_;
 wire _091_;
 wire _092_;
 wire _093_;
 wire _094_;
 wire _095_;
 wire _096_;
 wire _097_;
 wire _098_;
 wire _099_;
 wire _100_;
 wire _101_;
 wire _102_;
 wire _103_;
 wire _104_;
 wire _105_;
 wire _106_;
 wire _107_;
 wire _108_;
 wire _109_;
 wire _110_;
 wire _111_;
 wire _112_;
 wire _113_;
 wire _114_;
 wire _115_;
 wire _116_;
 wire _117_;
 wire _118_;
 wire _119_;
 wire _120_;
 wire _121_;
 wire _122_;
 wire _123_;
 wire _124_;
 wire _125_;
 wire _126_;
 wire _127_;
 wire _128_;
 wire _129_;
 wire _130_;
 wire _131_;
 wire clknet_0_clk;
 wire \a_reg[0] ;
 wire \a_reg[1] ;
 wire \a_reg[2] ;
 wire \a_reg[3] ;
 wire \a_reg[4] ;
 wire \a_reg[5] ;
 wire \a_reg[6] ;
 wire \a_reg[7] ;
 wire \alu_result[0] ;
 wire \alu_result[1] ;
 wire \alu_result[2] ;
 wire \alu_result[3] ;
 wire \alu_result[4] ;
 wire \alu_result[5] ;
 wire \alu_result[6] ;
 wire \alu_result[7] ;
 wire \b_reg[0] ;
 wire \b_reg[1] ;
 wire \b_reg[2] ;
 wire \b_reg[3] ;
 wire \b_reg[4] ;
 wire \b_reg[5] ;
 wire \b_reg[6] ;
 wire \b_reg[7] ;
 wire \opcode_reg[0] ;
 wire \opcode_reg[1] ;
 wire \opcode_reg[2] ;
 wire valid_stage1;
 wire net1;
 wire net2;
 wire net3;
 wire net4;
 wire net5;
 wire net6;
 wire net7;
 wire net8;
 wire net9;
 wire net10;
 wire net11;
 wire net12;
 wire net13;
 wire net14;
 wire net15;
 wire net16;
 wire net17;
 wire net18;
 wire net19;
 wire net20;
 wire net21;
 wire net22;
 wire net23;
 wire net24;
 wire net25;
 wire net26;
 wire net27;
 wire net28;
 wire net29;
 wire net30;
 wire clknet_2_0__leaf_clk;
 wire clknet_2_1__leaf_clk;
 wire clknet_2_2__leaf_clk;
 wire clknet_2_3__leaf_clk;
 wire net31;
 wire net32;
 wire net33;
 wire net34;
 wire net35;
 wire net36;
 wire net37;
 wire net38;
 wire net39;
 wire net40;
 wire net41;
 wire net42;
 wire net43;
 wire net44;
 wire net45;
 wire net46;
 wire net47;
 wire net48;
 wire net49;
 wire net50;
 wire net51;
 wire net52;
 wire net53;
 wire net54;
 wire net55;
 wire net56;

 sky130_fd_sc_hd__a32o_1 _133_ (.A1(\a_reg[5] ),
    .A2(\b_reg[5] ),
    .A3(_102_),
    .B1(_115_),
    .B2(net41),
    .X(_067_));
 sky130_fd_sc_hd__a2bb2o_1 _134_ (.A1_N(\a_reg[5] ),
    .A2_N(_100_),
    .B1(_103_),
    .B2(\a_reg[6] ),
    .X(_068_));
 sky130_fd_sc_hd__or4_1 _135_ (.A(_064_),
    .B(_066_),
    .C(net42),
    .D(_068_),
    .X(\alu_result[5] ));
 sky130_fd_sc_hd__a21o_1 _136_ (.A1(\b_reg[5] ),
    .A2(_105_),
    .B1(_056_),
    .X(_069_));
 sky130_fd_sc_hd__xnor2_1 _137_ (.A(\b_reg[6] ),
    .B(_069_),
    .Y(_070_));
 sky130_fd_sc_hd__and2_1 _138_ (.A(net52),
    .B(_070_),
    .X(_071_));
 sky130_fd_sc_hd__or2_1 _139_ (.A(net52),
    .B(_070_),
    .X(_072_));
 sky130_fd_sc_hd__nand2b_1 _140_ (.A_N(_071_),
    .B(_072_),
    .Y(_073_));
 sky130_fd_sc_hd__a21oi_1 _141_ (.A1(_045_),
    .A2(_059_),
    .B1(_060_),
    .Y(_074_));
 sky130_fd_sc_hd__a31o_1 _142_ (.A1(_047_),
    .A2(_049_),
    .A3(_061_),
    .B1(_074_),
    .X(_075_));
 sky130_fd_sc_hd__xnor2_1 _143_ (.A(_073_),
    .B(_075_),
    .Y(_076_));
 sky130_fd_sc_hd__a21oi_1 _144_ (.A1(net52),
    .A2(\b_reg[6] ),
    .B1(_095_),
    .Y(_077_));
 sky130_fd_sc_hd__o22a_1 _145_ (.A1(net52),
    .A2(\b_reg[6] ),
    .B1(_094_),
    .B2(_077_),
    .X(_078_));
 sky130_fd_sc_hd__nor2_1 _146_ (.A(net52),
    .B(_100_),
    .Y(_079_));
 sky130_fd_sc_hd__a22o_1 _147_ (.A1(\a_reg[7] ),
    .A2(_103_),
    .B1(_115_),
    .B2(\a_reg[5] ),
    .X(_080_));
 sky130_fd_sc_hd__a31o_1 _148_ (.A1(net52),
    .A2(\b_reg[6] ),
    .A3(_102_),
    .B1(_080_),
    .X(_081_));
 sky130_fd_sc_hd__or4_1 _149_ (.A(_096_),
    .B(_078_),
    .C(_079_),
    .D(net53),
    .X(_082_));
 sky130_fd_sc_hd__o21a_1 _150_ (.A1(_097_),
    .A2(_076_),
    .B1(net54),
    .X(\alu_result[6] ));
 sky130_fd_sc_hd__a21oi_1 _151_ (.A1(_072_),
    .A2(_075_),
    .B1(_071_),
    .Y(_083_));
 sky130_fd_sc_hd__xor2_1 _152_ (.A(\a_reg[7] ),
    .B(\b_reg[7] ),
    .X(_084_));
 sky130_fd_sc_hd__o21a_1 _153_ (.A1(\b_reg[6] ),
    .A2(_069_),
    .B1(_105_),
    .X(_085_));
 sky130_fd_sc_hd__xnor2_1 _154_ (.A(_084_),
    .B(_085_),
    .Y(_086_));
 sky130_fd_sc_hd__xnor2_1 _155_ (.A(_083_),
    .B(_086_),
    .Y(_087_));
 sky130_fd_sc_hd__nor2_1 _156_ (.A(\a_reg[7] ),
    .B(_100_),
    .Y(_088_));
 sky130_fd_sc_hd__a21oi_1 _157_ (.A1(\a_reg[7] ),
    .A2(\b_reg[7] ),
    .B1(_095_),
    .Y(_089_));
 sky130_fd_sc_hd__o22a_1 _158_ (.A1(\a_reg[7] ),
    .A2(\b_reg[7] ),
    .B1(_094_),
    .B2(_089_),
    .X(_090_));
 sky130_fd_sc_hd__a32o_1 _159_ (.A1(\a_reg[7] ),
    .A2(\b_reg[7] ),
    .A3(_102_),
    .B1(_115_),
    .B2(\a_reg[6] ),
    .X(_091_));
 sky130_fd_sc_hd__or3_1 _160_ (.A(_088_),
    .B(_090_),
    .C(_091_),
    .X(_092_));
 sky130_fd_sc_hd__a21o_1 _161_ (.A1(net50),
    .A2(_087_),
    .B1(_092_),
    .X(\alu_result[7] ));
 sky130_fd_sc_hd__inv_2 _162_ (.A(net20),
    .Y(_001_));
 sky130_fd_sc_hd__inv_2 _163_ (.A(net20),
    .Y(_002_));
 sky130_fd_sc_hd__inv_2 _164_ (.A(net20),
    .Y(_003_));
 sky130_fd_sc_hd__inv_2 _165_ (.A(net20),
    .Y(_004_));
 sky130_fd_sc_hd__inv_2 _166_ (.A(net20),
    .Y(_005_));
 sky130_fd_sc_hd__inv_2 _167_ (.A(net20),
    .Y(_006_));
 sky130_fd_sc_hd__inv_2 _168_ (.A(net20),
    .Y(_007_));
 sky130_fd_sc_hd__inv_2 _169_ (.A(net20),
    .Y(_008_));
 sky130_fd_sc_hd__inv_2 _170_ (.A(net20),
    .Y(_009_));
 sky130_fd_sc_hd__inv_2 _171_ (.A(net20),
    .Y(_010_));
 sky130_fd_sc_hd__inv_2 _172_ (.A(net20),
    .Y(_011_));
 sky130_fd_sc_hd__inv_2 _173_ (.A(net20),
    .Y(_012_));
 sky130_fd_sc_hd__inv_2 _174_ (.A(net20),
    .Y(_013_));
 sky130_fd_sc_hd__inv_2 _175_ (.A(net20),
    .Y(_014_));
 sky130_fd_sc_hd__inv_2 _176_ (.A(net20),
    .Y(_015_));
 sky130_fd_sc_hd__inv_2 _177_ (.A(net20),
    .Y(_016_));
 sky130_fd_sc_hd__inv_2 _178_ (.A(net20),
    .Y(_017_));
 sky130_fd_sc_hd__inv_2 _179_ (.A(net20),
    .Y(_018_));
 sky130_fd_sc_hd__inv_2 _180_ (.A(net20),
    .Y(_019_));
 sky130_fd_sc_hd__inv_2 _181_ (.A(net20),
    .Y(_020_));
 sky130_fd_sc_hd__inv_2 _182_ (.A(net20),
    .Y(_021_));
 sky130_fd_sc_hd__inv_2 _183_ (.A(net20),
    .Y(_022_));
 sky130_fd_sc_hd__inv_2 _184_ (.A(net20),
    .Y(_023_));
 sky130_fd_sc_hd__inv_2 _185_ (.A(net20),
    .Y(_024_));
 sky130_fd_sc_hd__inv_2 _186_ (.A(net20),
    .Y(_025_));
 sky130_fd_sc_hd__inv_2 _187_ (.A(net20),
    .Y(_026_));
 sky130_fd_sc_hd__inv_2 _188_ (.A(net20),
    .Y(_027_));
 sky130_fd_sc_hd__inv_2 _189_ (.A(net20),
    .Y(_028_));
 sky130_fd_sc_hd__inv_2 _190_ (.A(\a_reg[2] ),
    .Y(_093_));
 sky130_fd_sc_hd__inv_2 _191_ (.A(net20),
    .Y(_000_));
 sky130_fd_sc_hd__and3b_2 _192_ (.A_N(\opcode_reg[2] ),
    .B(\opcode_reg[1] ),
    .C(\opcode_reg[0] ),
    .X(_094_));
 sky130_fd_sc_hd__or3b_4 _193_ (.A(\opcode_reg[1] ),
    .B(\opcode_reg[0] ),
    .C_N(\opcode_reg[2] ),
    .X(_095_));
 sky130_fd_sc_hd__nor2_2 _194_ (.A(\opcode_reg[2] ),
    .B(net49),
    .Y(_096_));
 sky130_fd_sc_hd__or2_2 _195_ (.A(\opcode_reg[2] ),
    .B(net49),
    .X(_097_));
 sky130_fd_sc_hd__a22oi_1 _196_ (.A1(\b_reg[0] ),
    .A2(net32),
    .B1(_095_),
    .B2(_097_),
    .Y(_098_));
 sky130_fd_sc_hd__o22a_1 _197_ (.A1(\b_reg[0] ),
    .A2(net32),
    .B1(_094_),
    .B2(_098_),
    .X(_099_));
 sky130_fd_sc_hd__nand3b_4 _198_ (.A_N(\opcode_reg[1] ),
    .B(\opcode_reg[0] ),
    .C(\opcode_reg[2] ),
    .Y(_100_));
 sky130_fd_sc_hd__nor2_1 _199_ (.A(net32),
    .B(_100_),
    .Y(_101_));
 sky130_fd_sc_hd__nor3b_4 _200_ (.A(\opcode_reg[2] ),
    .B(\opcode_reg[0] ),
    .C_N(\opcode_reg[1] ),
    .Y(_102_));
 sky130_fd_sc_hd__and3_2 _201_ (.A(\opcode_reg[2] ),
    .B(\opcode_reg[1] ),
    .C(\opcode_reg[0] ),
    .X(_103_));
 sky130_fd_sc_hd__a32o_1 _202_ (.A1(\b_reg[0] ),
    .A2(net32),
    .A3(_102_),
    .B1(_103_),
    .B2(\a_reg[1] ),
    .X(_104_));
 sky130_fd_sc_hd__or3_1 _203_ (.A(net33),
    .B(_101_),
    .C(_104_),
    .X(\alu_result[0] ));
 sky130_fd_sc_hd__or3b_4 _204_ (.A(\opcode_reg[2] ),
    .B(\opcode_reg[1] ),
    .C_N(\opcode_reg[0] ),
    .X(_105_));
 sky130_fd_sc_hd__a21oi_1 _205_ (.A1(\b_reg[0] ),
    .A2(_105_),
    .B1(\b_reg[1] ),
    .Y(_106_));
 sky130_fd_sc_hd__and3_1 _206_ (.A(\b_reg[0] ),
    .B(\b_reg[1] ),
    .C(_105_),
    .X(_107_));
 sky130_fd_sc_hd__o21a_1 _207_ (.A1(_106_),
    .A2(_107_),
    .B1(\a_reg[1] ),
    .X(_108_));
 sky130_fd_sc_hd__or3_1 _208_ (.A(\a_reg[1] ),
    .B(_106_),
    .C(_107_),
    .X(_109_));
 sky130_fd_sc_hd__and2b_1 _209_ (.A_N(_108_),
    .B(_109_),
    .X(_110_));
 sky130_fd_sc_hd__nand2b_1 _210_ (.A_N(net32),
    .B(\b_reg[0] ),
    .Y(_111_));
 sky130_fd_sc_hd__xor2_1 _211_ (.A(_110_),
    .B(_111_),
    .X(_112_));
 sky130_fd_sc_hd__a21oi_1 _212_ (.A1(\a_reg[1] ),
    .A2(net35),
    .B1(_095_),
    .Y(_113_));
 sky130_fd_sc_hd__o22a_1 _213_ (.A1(\a_reg[1] ),
    .A2(net35),
    .B1(_094_),
    .B2(_113_),
    .X(_114_));
 sky130_fd_sc_hd__and3b_2 _214_ (.A_N(\opcode_reg[0] ),
    .B(\opcode_reg[1] ),
    .C(\opcode_reg[2] ),
    .X(_115_));
 sky130_fd_sc_hd__a2bb2o_1 _215_ (.A1_N(\a_reg[1] ),
    .A2_N(_100_),
    .B1(_103_),
    .B2(\a_reg[2] ),
    .X(_116_));
 sky130_fd_sc_hd__a31o_1 _216_ (.A1(\a_reg[1] ),
    .A2(net35),
    .A3(_102_),
    .B1(_116_),
    .X(_117_));
 sky130_fd_sc_hd__a211o_1 _217_ (.A1(net32),
    .A2(_115_),
    .B1(_117_),
    .C1(_096_),
    .X(_118_));
 sky130_fd_sc_hd__o22a_1 _218_ (.A1(_097_),
    .A2(_112_),
    .B1(net36),
    .B2(_118_),
    .X(\alu_result[1] ));
 sky130_fd_sc_hd__a21oi_1 _219_ (.A1(\a_reg[2] ),
    .A2(net46),
    .B1(_095_),
    .Y(_119_));
 sky130_fd_sc_hd__o22a_1 _220_ (.A1(\a_reg[2] ),
    .A2(net46),
    .B1(_094_),
    .B2(_119_),
    .X(_120_));
 sky130_fd_sc_hd__nor2_1 _221_ (.A(\a_reg[2] ),
    .B(_100_),
    .Y(_121_));
 sky130_fd_sc_hd__a311o_1 _222_ (.A1(\a_reg[2] ),
    .A2(net46),
    .A3(_102_),
    .B1(_121_),
    .C1(_096_),
    .X(_122_));
 sky130_fd_sc_hd__a221o_1 _223_ (.A1(\a_reg[3] ),
    .A2(_103_),
    .B1(_115_),
    .B2(\a_reg[1] ),
    .C1(_120_),
    .X(_123_));
 sky130_fd_sc_hd__a21o_1 _224_ (.A1(_109_),
    .A2(_111_),
    .B1(_108_),
    .X(_124_));
 sky130_fd_sc_hd__or2_1 _225_ (.A(\b_reg[0] ),
    .B(\b_reg[1] ),
    .X(_125_));
 sky130_fd_sc_hd__a21o_1 _226_ (.A1(_105_),
    .A2(_125_),
    .B1(\b_reg[2] ),
    .X(_126_));
 sky130_fd_sc_hd__nand3_1 _227_ (.A(\b_reg[2] ),
    .B(_105_),
    .C(_125_),
    .Y(_127_));
 sky130_fd_sc_hd__a21oi_1 _228_ (.A1(_126_),
    .A2(_127_),
    .B1(_093_),
    .Y(_128_));
 sky130_fd_sc_hd__and3_1 _229_ (.A(_093_),
    .B(_126_),
    .C(_127_),
    .X(_129_));
 sky130_fd_sc_hd__nor2_1 _230_ (.A(_128_),
    .B(_129_),
    .Y(_130_));
 sky130_fd_sc_hd__xor2_1 _231_ (.A(_124_),
    .B(_130_),
    .X(_131_));
 sky130_fd_sc_hd__o22a_1 _232_ (.A1(net47),
    .A2(_123_),
    .B1(_131_),
    .B2(_097_),
    .X(\alu_result[2] ));
 sky130_fd_sc_hd__or3_1 _233_ (.A(\b_reg[0] ),
    .B(\b_reg[1] ),
    .C(\b_reg[2] ),
    .X(_029_));
 sky130_fd_sc_hd__and3_1 _234_ (.A(\b_reg[3] ),
    .B(_105_),
    .C(_029_),
    .X(_030_));
 sky130_fd_sc_hd__a21oi_1 _235_ (.A1(_105_),
    .A2(_029_),
    .B1(\b_reg[3] ),
    .Y(_031_));
 sky130_fd_sc_hd__o21a_1 _236_ (.A1(_030_),
    .A2(_031_),
    .B1(\a_reg[3] ),
    .X(_032_));
 sky130_fd_sc_hd__nor3_1 _237_ (.A(\a_reg[3] ),
    .B(_030_),
    .C(_031_),
    .Y(_033_));
 sky130_fd_sc_hd__nor2_1 _238_ (.A(_032_),
    .B(_033_),
    .Y(_034_));
 sky130_fd_sc_hd__a21o_1 _239_ (.A1(_124_),
    .A2(_130_),
    .B1(_128_),
    .X(_035_));
 sky130_fd_sc_hd__xor2_1 _240_ (.A(_034_),
    .B(_035_),
    .X(_036_));
 sky130_fd_sc_hd__a21oi_1 _241_ (.A1(\a_reg[3] ),
    .A2(net38),
    .B1(_095_),
    .Y(_037_));
 sky130_fd_sc_hd__o22a_1 _242_ (.A1(\a_reg[3] ),
    .A2(net38),
    .B1(_094_),
    .B2(_037_),
    .X(_038_));
 sky130_fd_sc_hd__a32o_1 _243_ (.A1(\a_reg[3] ),
    .A2(net38),
    .A3(_102_),
    .B1(_103_),
    .B2(\a_reg[4] ),
    .X(_039_));
 sky130_fd_sc_hd__nor2_1 _244_ (.A(\a_reg[3] ),
    .B(_100_),
    .Y(_040_));
 sky130_fd_sc_hd__a211o_1 _245_ (.A1(\a_reg[2] ),
    .A2(_115_),
    .B1(_039_),
    .C1(_040_),
    .X(_041_));
 sky130_fd_sc_hd__a211o_1 _246_ (.A1(_096_),
    .A2(_036_),
    .B1(net39),
    .C1(_041_),
    .X(\alu_result[3] ));
 sky130_fd_sc_hd__o21a_1 _247_ (.A1(\b_reg[3] ),
    .A2(_029_),
    .B1(_105_),
    .X(_042_));
 sky130_fd_sc_hd__nor2_1 _248_ (.A(\b_reg[4] ),
    .B(_042_),
    .Y(_043_));
 sky130_fd_sc_hd__and2_1 _249_ (.A(\b_reg[4] ),
    .B(_042_),
    .X(_044_));
 sky130_fd_sc_hd__o21ai_1 _250_ (.A1(_043_),
    .A2(_044_),
    .B1(net41),
    .Y(_045_));
 sky130_fd_sc_hd__or3_1 _251_ (.A(\a_reg[4] ),
    .B(_043_),
    .C(_044_),
    .X(_046_));
 sky130_fd_sc_hd__and2_1 _252_ (.A(_045_),
    .B(_046_),
    .X(_047_));
 sky130_fd_sc_hd__o32a_1 _253_ (.A1(\a_reg[3] ),
    .A2(_030_),
    .A3(_031_),
    .B1(_032_),
    .B2(_128_),
    .X(_048_));
 sky130_fd_sc_hd__a31o_1 _254_ (.A1(_124_),
    .A2(_130_),
    .A3(_034_),
    .B1(_048_),
    .X(_049_));
 sky130_fd_sc_hd__xor2_1 _255_ (.A(_047_),
    .B(_049_),
    .X(_050_));
 sky130_fd_sc_hd__a21oi_1 _256_ (.A1(net41),
    .A2(net44),
    .B1(_095_),
    .Y(_051_));
 sky130_fd_sc_hd__o22a_1 _257_ (.A1(net41),
    .A2(net44),
    .B1(_094_),
    .B2(_051_),
    .X(_052_));
 sky130_fd_sc_hd__nor2_1 _258_ (.A(net41),
    .B(_100_),
    .Y(_053_));
 sky130_fd_sc_hd__a221o_1 _259_ (.A1(\a_reg[5] ),
    .A2(_103_),
    .B1(_115_),
    .B2(\a_reg[3] ),
    .C1(_053_),
    .X(_054_));
 sky130_fd_sc_hd__a311o_1 _260_ (.A1(net41),
    .A2(net44),
    .A3(_102_),
    .B1(_054_),
    .C1(_096_),
    .X(_055_));
 sky130_fd_sc_hd__o22a_1 _261_ (.A1(_097_),
    .A2(_050_),
    .B1(_052_),
    .B2(_055_),
    .X(\alu_result[4] ));
 sky130_fd_sc_hd__o31a_1 _262_ (.A1(\b_reg[3] ),
    .A2(\b_reg[4] ),
    .A3(_029_),
    .B1(_105_),
    .X(_056_));
 sky130_fd_sc_hd__xnor2_1 _263_ (.A(\b_reg[5] ),
    .B(_056_),
    .Y(_057_));
 sky130_fd_sc_hd__and2_1 _264_ (.A(\a_reg[5] ),
    .B(_057_),
    .X(_058_));
 sky130_fd_sc_hd__nand2_1 _265_ (.A(\a_reg[5] ),
    .B(_057_),
    .Y(_059_));
 sky130_fd_sc_hd__nor2_1 _266_ (.A(\a_reg[5] ),
    .B(_057_),
    .Y(_060_));
 sky130_fd_sc_hd__nor2_1 _267_ (.A(_058_),
    .B(_060_),
    .Y(_061_));
 sky130_fd_sc_hd__a21bo_1 _268_ (.A1(_047_),
    .A2(_049_),
    .B1_N(_045_),
    .X(_062_));
 sky130_fd_sc_hd__xnor2_1 _269_ (.A(_061_),
    .B(_062_),
    .Y(_063_));
 sky130_fd_sc_hd__nor2_1 _270_ (.A(_097_),
    .B(_063_),
    .Y(_064_));
 sky130_fd_sc_hd__a21oi_1 _271_ (.A1(\a_reg[5] ),
    .A2(\b_reg[5] ),
    .B1(_095_),
    .Y(_065_));
 sky130_fd_sc_hd__o22a_1 _272_ (.A1(\a_reg[5] ),
    .A2(\b_reg[5] ),
    .B1(_094_),
    .B2(_065_),
    .X(_066_));
 sky130_fd_sc_hd__dfrtp_1 _273_ (.CLK(clknet_2_2__leaf_clk),
    .D(net34),
    .RESET_B(_000_),
    .Q(net21));
 sky130_fd_sc_hd__dfrtp_1 _274_ (.CLK(clknet_2_2__leaf_clk),
    .D(net37),
    .RESET_B(_001_),
    .Q(net22));
 sky130_fd_sc_hd__dfrtp_1 _275_ (.CLK(clknet_2_3__leaf_clk),
    .D(net48),
    .RESET_B(_002_),
    .Q(net23));
 sky130_fd_sc_hd__dfrtp_1 _276_ (.CLK(clknet_2_3__leaf_clk),
    .D(net40),
    .RESET_B(_003_),
    .Q(net24));
 sky130_fd_sc_hd__dfrtp_1 _277_ (.CLK(clknet_2_3__leaf_clk),
    .D(net45),
    .RESET_B(_004_),
    .Q(net25));
 sky130_fd_sc_hd__dfrtp_1 _278_ (.CLK(clknet_2_3__leaf_clk),
    .D(net43),
    .RESET_B(_005_),
    .Q(net26));
 sky130_fd_sc_hd__dfrtp_1 _279_ (.CLK(clknet_2_1__leaf_clk),
    .D(net55),
    .RESET_B(_006_),
    .Q(net27));
 sky130_fd_sc_hd__dfrtp_1 _280_ (.CLK(clknet_2_1__leaf_clk),
    .D(net51),
    .RESET_B(_007_),
    .Q(net28));
 sky130_fd_sc_hd__dfrtp_1 _281_ (.CLK(clknet_2_0__leaf_clk),
    .D(net31),
    .RESET_B(_008_),
    .Q(net29));
 sky130_fd_sc_hd__dfrtp_2 _282_ (.CLK(clknet_2_0__leaf_clk),
    .D(net1),
    .RESET_B(_009_),
    .Q(\a_reg[0] ));
 sky130_fd_sc_hd__dfrtp_2 _283_ (.CLK(clknet_2_2__leaf_clk),
    .D(net2),
    .RESET_B(_010_),
    .Q(\a_reg[1] ));
 sky130_fd_sc_hd__dfrtp_2 _284_ (.CLK(clknet_2_2__leaf_clk),
    .D(net3),
    .RESET_B(_011_),
    .Q(\a_reg[2] ));
 sky130_fd_sc_hd__dfrtp_4 _285_ (.CLK(clknet_2_0__leaf_clk),
    .D(net4),
    .RESET_B(_012_),
    .Q(\a_reg[3] ));
 sky130_fd_sc_hd__dfrtp_2 _286_ (.CLK(clknet_2_1__leaf_clk),
    .D(net5),
    .RESET_B(_013_),
    .Q(\a_reg[4] ));
 sky130_fd_sc_hd__dfrtp_4 _287_ (.CLK(clknet_2_1__leaf_clk),
    .D(net6),
    .RESET_B(_014_),
    .Q(\a_reg[5] ));
 sky130_fd_sc_hd__dfrtp_2 _288_ (.CLK(clknet_2_1__leaf_clk),
    .D(net7),
    .RESET_B(_015_),
    .Q(\a_reg[6] ));
 sky130_fd_sc_hd__dfrtp_2 _289_ (.CLK(clknet_2_1__leaf_clk),
    .D(net8),
    .RESET_B(_016_),
    .Q(\a_reg[7] ));
 sky130_fd_sc_hd__dfrtp_2 _290_ (.CLK(clknet_2_0__leaf_clk),
    .D(net9),
    .RESET_B(_017_),
    .Q(\b_reg[0] ));
 sky130_fd_sc_hd__dfrtp_2 _291_ (.CLK(clknet_2_2__leaf_clk),
    .D(net10),
    .RESET_B(_018_),
    .Q(\b_reg[1] ));
 sky130_fd_sc_hd__dfrtp_2 _292_ (.CLK(clknet_2_2__leaf_clk),
    .D(net11),
    .RESET_B(_019_),
    .Q(\b_reg[2] ));
 sky130_fd_sc_hd__dfrtp_2 _293_ (.CLK(clknet_2_1__leaf_clk),
    .D(net12),
    .RESET_B(_020_),
    .Q(\b_reg[3] ));
 sky130_fd_sc_hd__dfrtp_1 _294_ (.CLK(clknet_2_3__leaf_clk),
    .D(net13),
    .RESET_B(_021_),
    .Q(\b_reg[4] ));
 sky130_fd_sc_hd__dfrtp_1 _295_ (.CLK(clknet_2_1__leaf_clk),
    .D(net14),
    .RESET_B(_022_),
    .Q(\b_reg[5] ));
 sky130_fd_sc_hd__dfrtp_1 _296_ (.CLK(clknet_2_1__leaf_clk),
    .D(net15),
    .RESET_B(_023_),
    .Q(\b_reg[6] ));
 sky130_fd_sc_hd__dfrtp_1 _297_ (.CLK(clknet_2_1__leaf_clk),
    .D(net16),
    .RESET_B(_024_),
    .Q(\b_reg[7] ));
 sky130_fd_sc_hd__dfrtp_4 _298_ (.CLK(clknet_2_0__leaf_clk),
    .D(net17),
    .RESET_B(_025_),
    .Q(\opcode_reg[0] ));
 sky130_fd_sc_hd__dfrtp_2 _299_ (.CLK(clknet_2_0__leaf_clk),
    .D(net18),
    .RESET_B(_026_),
    .Q(\opcode_reg[1] ));
 sky130_fd_sc_hd__dfrtp_4 _300_ (.CLK(clknet_2_0__leaf_clk),
    .D(net19),
    .RESET_B(_027_),
    .Q(\opcode_reg[2] ));
 sky130_fd_sc_hd__dfrtp_1 _301_ (.CLK(clknet_2_0__leaf_clk),
    .D(net30),
    .RESET_B(_028_),
    .Q(valid_stage1));
 sky130_fd_sc_hd__clkbuf_16 clkbuf_0_clk (.A(clk),
    .X(clknet_0_clk));
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_0_Right_0 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_1_Right_1 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_2_Right_2 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_3_Right_3 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_4_Right_4 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_5_Right_5 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_6_Right_6 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_7_Right_7 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_8_Right_8 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_9_Right_9 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_10_Right_10 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_11_Right_11 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_12_Right_12 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_13_Right_13 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_14_Right_14 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_15_Right_15 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_16_Right_16 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_17_Right_17 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_18_Right_18 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_19_Right_19 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_20_Right_20 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_21_Right_21 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_22_Right_22 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_23_Right_23 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_24_Right_24 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_0_Left_25 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_1_Left_26 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_2_Left_27 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_3_Left_28 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_4_Left_29 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_5_Left_30 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_6_Left_31 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_7_Left_32 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_8_Left_33 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_9_Left_34 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_10_Left_35 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_11_Left_36 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_12_Left_37 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_13_Left_38 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_14_Left_39 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_15_Left_40 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_16_Left_41 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_17_Left_42 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_18_Left_43 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_19_Left_44 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_20_Left_45 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_21_Left_46 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_22_Left_47 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_23_Left_48 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_24_Left_49 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_0_50 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_0_51 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_0_52 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_0_53 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_0_54 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_1_55 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_1_56 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_2_57 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_2_58 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_2_59 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_3_60 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_3_61 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_4_62 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_4_63 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_4_64 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_5_65 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_5_66 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_6_67 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_6_68 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_6_69 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_7_70 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_7_71 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_8_72 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_8_73 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_8_74 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_9_75 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_9_76 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_10_77 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_10_78 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_10_79 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_11_80 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_11_81 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_12_82 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_12_83 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_12_84 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_13_85 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_13_86 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_14_87 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_14_88 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_14_89 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_15_90 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_15_91 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_16_92 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_16_93 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_16_94 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_17_95 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_17_96 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_18_97 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_18_98 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_18_99 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_19_100 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_19_101 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_20_102 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_20_103 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_20_104 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_21_105 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_21_106 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_22_107 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_22_108 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_22_109 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_23_110 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_23_111 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_24_112 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_24_113 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_24_114 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_24_115 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_24_116 ();
 sky130_fd_sc_hd__clkbuf_1 input1 (.A(a[0]),
    .X(net1));
 sky130_fd_sc_hd__clkbuf_1 input2 (.A(a[1]),
    .X(net2));
 sky130_fd_sc_hd__clkbuf_1 input3 (.A(a[2]),
    .X(net3));
 sky130_fd_sc_hd__clkbuf_1 input4 (.A(a[3]),
    .X(net4));
 sky130_fd_sc_hd__clkbuf_1 input5 (.A(a[4]),
    .X(net5));
 sky130_fd_sc_hd__clkbuf_1 input6 (.A(a[5]),
    .X(net6));
 sky130_fd_sc_hd__clkbuf_1 input7 (.A(a[6]),
    .X(net7));
 sky130_fd_sc_hd__clkbuf_1 input8 (.A(a[7]),
    .X(net8));
 sky130_fd_sc_hd__clkbuf_1 input9 (.A(b[0]),
    .X(net9));
 sky130_fd_sc_hd__clkbuf_1 input10 (.A(b[1]),
    .X(net10));
 sky130_fd_sc_hd__clkbuf_1 input11 (.A(b[2]),
    .X(net11));
 sky130_fd_sc_hd__clkbuf_1 input12 (.A(b[3]),
    .X(net12));
 sky130_fd_sc_hd__clkbuf_1 input13 (.A(b[4]),
    .X(net13));
 sky130_fd_sc_hd__clkbuf_1 input14 (.A(b[5]),
    .X(net14));
 sky130_fd_sc_hd__clkbuf_1 input15 (.A(b[6]),
    .X(net15));
 sky130_fd_sc_hd__clkbuf_1 input16 (.A(b[7]),
    .X(net16));
 sky130_fd_sc_hd__clkbuf_1 input17 (.A(opcode[0]),
    .X(net17));
 sky130_fd_sc_hd__clkbuf_1 input18 (.A(opcode[1]),
    .X(net18));
 sky130_fd_sc_hd__clkbuf_1 input19 (.A(opcode[2]),
    .X(net19));
 sky130_fd_sc_hd__buf_12 input20 (.A(rst),
    .X(net20));
 sky130_fd_sc_hd__buf_4 output21 (.A(net21),
    .X(result[0]));
 sky130_fd_sc_hd__buf_4 output22 (.A(net22),
    .X(result[1]));
 sky130_fd_sc_hd__buf_4 output23 (.A(net23),
    .X(result[2]));
 sky130_fd_sc_hd__buf_4 output24 (.A(net24),
    .X(result[3]));
 sky130_fd_sc_hd__buf_4 output25 (.A(net25),
    .X(result[4]));
 sky130_fd_sc_hd__buf_4 output26 (.A(net26),
    .X(result[5]));
 sky130_fd_sc_hd__buf_4 output27 (.A(net27),
    .X(result[6]));
 sky130_fd_sc_hd__buf_4 output28 (.A(net28),
    .X(result[7]));
 sky130_fd_sc_hd__buf_4 output29 (.A(net29),
    .X(valid));
 sky130_fd_sc_hd__conb_1 _301__30 (.HI(net30));
 sky130_fd_sc_hd__clkbuf_16 clkbuf_2_0__f_clk (.A(clknet_0_clk),
    .X(clknet_2_0__leaf_clk));
 sky130_fd_sc_hd__clkbuf_16 clkbuf_2_1__f_clk (.A(clknet_0_clk),
    .X(clknet_2_1__leaf_clk));
 sky130_fd_sc_hd__clkbuf_16 clkbuf_2_2__f_clk (.A(clknet_0_clk),
    .X(clknet_2_2__leaf_clk));
 sky130_fd_sc_hd__clkbuf_16 clkbuf_2_3__f_clk (.A(clknet_0_clk),
    .X(clknet_2_3__leaf_clk));
 sky130_fd_sc_hd__clkbuf_8 clkload0 (.A(clknet_2_0__leaf_clk));
 sky130_fd_sc_hd__bufinv_16 clkload1 (.A(clknet_2_2__leaf_clk));
 sky130_fd_sc_hd__inv_4 clkload2 (.A(clknet_2_3__leaf_clk));
 sky130_fd_sc_hd__dlygate4sd3_1 hold1 (.A(net56),
    .X(net31));
 sky130_fd_sc_hd__dlygate4sd3_1 hold2 (.A(\a_reg[0] ),
    .X(net32));
 sky130_fd_sc_hd__dlygate4sd3_1 hold3 (.A(_099_),
    .X(net33));
 sky130_fd_sc_hd__dlygate4sd3_1 hold4 (.A(\alu_result[0] ),
    .X(net34));
 sky130_fd_sc_hd__dlygate4sd3_1 hold5 (.A(\b_reg[1] ),
    .X(net35));
 sky130_fd_sc_hd__dlygate4sd3_1 hold6 (.A(_114_),
    .X(net36));
 sky130_fd_sc_hd__dlygate4sd3_1 hold7 (.A(\alu_result[1] ),
    .X(net37));
 sky130_fd_sc_hd__dlygate4sd3_1 hold8 (.A(\b_reg[3] ),
    .X(net38));
 sky130_fd_sc_hd__dlygate4sd3_1 hold9 (.A(_038_),
    .X(net39));
 sky130_fd_sc_hd__dlygate4sd3_1 hold10 (.A(\alu_result[3] ),
    .X(net40));
 sky130_fd_sc_hd__dlygate4sd3_1 hold11 (.A(\a_reg[4] ),
    .X(net41));
 sky130_fd_sc_hd__dlygate4sd3_1 hold12 (.A(_067_),
    .X(net42));
 sky130_fd_sc_hd__dlygate4sd3_1 hold13 (.A(\alu_result[5] ),
    .X(net43));
 sky130_fd_sc_hd__dlygate4sd3_1 hold14 (.A(\b_reg[4] ),
    .X(net44));
 sky130_fd_sc_hd__dlygate4sd3_1 hold15 (.A(\alu_result[4] ),
    .X(net45));
 sky130_fd_sc_hd__dlygate4sd3_1 hold16 (.A(\b_reg[2] ),
    .X(net46));
 sky130_fd_sc_hd__dlygate4sd3_1 hold17 (.A(_122_),
    .X(net47));
 sky130_fd_sc_hd__dlygate4sd3_1 hold18 (.A(\alu_result[2] ),
    .X(net48));
 sky130_fd_sc_hd__dlygate4sd3_1 hold19 (.A(\opcode_reg[1] ),
    .X(net49));
 sky130_fd_sc_hd__dlygate4sd3_1 hold20 (.A(_096_),
    .X(net50));
 sky130_fd_sc_hd__dlygate4sd3_1 hold21 (.A(\alu_result[7] ),
    .X(net51));
 sky130_fd_sc_hd__dlygate4sd3_1 hold22 (.A(\a_reg[6] ),
    .X(net52));
 sky130_fd_sc_hd__dlygate4sd3_1 hold23 (.A(_081_),
    .X(net53));
 sky130_fd_sc_hd__dlygate4sd3_1 hold24 (.A(_082_),
    .X(net54));
 sky130_fd_sc_hd__dlygate4sd3_1 hold25 (.A(\alu_result[6] ),
    .X(net55));
 sky130_fd_sc_hd__dlygate4sd3_1 hold26 (.A(valid_stage1),
    .X(net56));
 sky130_ef_sc_hd__decap_12 FILLER_0_3 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_15 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_27 ();
 sky130_fd_sc_hd__decap_8 FILLER_0_29 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_37 ();
 sky130_fd_sc_hd__decap_4 FILLER_0_41 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_51 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_55 ();
 sky130_fd_sc_hd__fill_2 FILLER_0_57 ();
 sky130_fd_sc_hd__decap_4 FILLER_0_62 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_72 ();
 sky130_fd_sc_hd__decap_4 FILLER_0_76 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_83 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_85 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_97 ();
 sky130_fd_sc_hd__decap_3 FILLER_0_109 ();
 sky130_fd_sc_hd__fill_2 FILLER_0_113 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_121 ();
 sky130_fd_sc_hd__decap_6 FILLER_0_133 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_139 ();
 sky130_fd_sc_hd__decap_6 FILLER_0_141 ();
 sky130_ef_sc_hd__decap_12 FILLER_1_3 ();
 sky130_fd_sc_hd__decap_4 FILLER_1_15 ();
 sky130_fd_sc_hd__fill_1 FILLER_1_19 ();
 sky130_ef_sc_hd__decap_12 FILLER_1_23 ();
 sky130_ef_sc_hd__decap_12 FILLER_1_38 ();
 sky130_fd_sc_hd__decap_6 FILLER_1_50 ();
 sky130_fd_sc_hd__fill_2 FILLER_1_63 ();
 sky130_fd_sc_hd__decap_3 FILLER_1_68 ();
 sky130_ef_sc_hd__decap_12 FILLER_1_113 ();
 sky130_ef_sc_hd__decap_12 FILLER_1_125 ();
 sky130_fd_sc_hd__decap_8 FILLER_1_137 ();
 sky130_fd_sc_hd__fill_2 FILLER_1_145 ();
 sky130_fd_sc_hd__decap_4 FILLER_2_3 ();
 sky130_fd_sc_hd__fill_1 FILLER_2_7 ();
 sky130_fd_sc_hd__fill_2 FILLER_2_52 ();
 sky130_fd_sc_hd__decap_6 FILLER_2_75 ();
 sky130_ef_sc_hd__decap_12 FILLER_2_109 ();
 sky130_fd_sc_hd__decap_3 FILLER_2_121 ();
 sky130_fd_sc_hd__decap_6 FILLER_2_141 ();
 sky130_fd_sc_hd__decap_8 FILLER_3_3 ();
 sky130_fd_sc_hd__fill_1 FILLER_3_11 ();
 sky130_ef_sc_hd__decap_12 FILLER_3_15 ();
 sky130_ef_sc_hd__decap_12 FILLER_3_77 ();
 sky130_fd_sc_hd__fill_1 FILLER_3_89 ();
 sky130_fd_sc_hd__decap_6 FILLER_3_106 ();
 sky130_ef_sc_hd__decap_12 FILLER_3_113 ();
 sky130_ef_sc_hd__decap_12 FILLER_3_125 ();
 sky130_fd_sc_hd__decap_8 FILLER_3_137 ();
 sky130_fd_sc_hd__fill_2 FILLER_3_145 ();
 sky130_ef_sc_hd__decap_12 FILLER_4_3 ();
 sky130_ef_sc_hd__decap_12 FILLER_4_15 ();
 sky130_fd_sc_hd__fill_1 FILLER_4_27 ();
 sky130_fd_sc_hd__fill_1 FILLER_4_29 ();
 sky130_fd_sc_hd__decap_8 FILLER_4_38 ();
 sky130_fd_sc_hd__fill_1 FILLER_4_46 ();
 sky130_ef_sc_hd__decap_12 FILLER_4_68 ();
 sky130_fd_sc_hd__decap_4 FILLER_4_80 ();
 sky130_fd_sc_hd__decap_8 FILLER_4_85 ();
 sky130_fd_sc_hd__fill_1 FILLER_4_93 ();
 sky130_ef_sc_hd__decap_12 FILLER_4_110 ();
 sky130_ef_sc_hd__decap_12 FILLER_4_122 ();
 sky130_fd_sc_hd__decap_6 FILLER_4_134 ();
 sky130_fd_sc_hd__decap_6 FILLER_4_141 ();
 sky130_fd_sc_hd__decap_8 FILLER_5_3 ();
 sky130_fd_sc_hd__fill_1 FILLER_5_11 ();
 sky130_ef_sc_hd__decap_12 FILLER_5_35 ();
 sky130_fd_sc_hd__fill_1 FILLER_5_47 ();
 sky130_ef_sc_hd__decap_12 FILLER_5_68 ();
 sky130_fd_sc_hd__fill_2 FILLER_5_80 ();
 sky130_ef_sc_hd__decap_12 FILLER_5_113 ();
 sky130_ef_sc_hd__decap_12 FILLER_5_125 ();
 sky130_fd_sc_hd__decap_8 FILLER_5_137 ();
 sky130_fd_sc_hd__fill_2 FILLER_5_145 ();
 sky130_ef_sc_hd__decap_12 FILLER_6_3 ();
 sky130_fd_sc_hd__decap_6 FILLER_6_15 ();
 sky130_fd_sc_hd__fill_1 FILLER_6_21 ();
 sky130_fd_sc_hd__decap_3 FILLER_6_25 ();
 sky130_fd_sc_hd__decap_8 FILLER_6_29 ();
 sky130_fd_sc_hd__decap_3 FILLER_6_37 ();
 sky130_fd_sc_hd__decap_6 FILLER_6_74 ();
 sky130_fd_sc_hd__fill_2 FILLER_6_85 ();
 sky130_ef_sc_hd__decap_12 FILLER_6_122 ();
 sky130_fd_sc_hd__fill_1 FILLER_6_134 ();
 sky130_fd_sc_hd__fill_2 FILLER_6_138 ();
 sky130_fd_sc_hd__decap_3 FILLER_6_141 ();
 sky130_fd_sc_hd__decap_6 FILLER_7_6 ();
 sky130_fd_sc_hd__fill_1 FILLER_7_12 ();
 sky130_fd_sc_hd__fill_1 FILLER_7_36 ();
 sky130_fd_sc_hd__fill_2 FILLER_7_54 ();
 sky130_fd_sc_hd__fill_1 FILLER_7_63 ();
 sky130_fd_sc_hd__fill_2 FILLER_7_72 ();
 sky130_fd_sc_hd__fill_2 FILLER_7_81 ();
 sky130_fd_sc_hd__decap_8 FILLER_7_113 ();
 sky130_fd_sc_hd__decap_3 FILLER_7_121 ();
 sky130_fd_sc_hd__fill_2 FILLER_7_145 ();
 sky130_ef_sc_hd__decap_12 FILLER_8_3 ();
 sky130_fd_sc_hd__decap_6 FILLER_8_15 ();
 sky130_fd_sc_hd__fill_1 FILLER_8_21 ();
 sky130_fd_sc_hd__fill_2 FILLER_8_29 ();
 sky130_fd_sc_hd__fill_1 FILLER_8_71 ();
 sky130_fd_sc_hd__fill_1 FILLER_8_92 ();
 sky130_ef_sc_hd__decap_12 FILLER_8_115 ();
 sky130_fd_sc_hd__decap_8 FILLER_8_127 ();
 sky130_fd_sc_hd__fill_2 FILLER_8_138 ();
 sky130_fd_sc_hd__decap_3 FILLER_9_9 ();
 sky130_fd_sc_hd__fill_2 FILLER_9_33 ();
 sky130_fd_sc_hd__fill_1 FILLER_9_55 ();
 sky130_fd_sc_hd__decap_8 FILLER_9_57 ();
 sky130_fd_sc_hd__fill_2 FILLER_9_65 ();
 sky130_fd_sc_hd__decap_3 FILLER_9_89 ();
 sky130_fd_sc_hd__fill_2 FILLER_9_110 ();
 sky130_fd_sc_hd__decap_4 FILLER_9_121 ();
 sky130_fd_sc_hd__fill_2 FILLER_9_145 ();
 sky130_fd_sc_hd__fill_2 FILLER_10_26 ();
 sky130_fd_sc_hd__fill_1 FILLER_10_29 ();
 sky130_ef_sc_hd__decap_12 FILLER_10_59 ();
 sky130_fd_sc_hd__fill_2 FILLER_10_71 ();
 sky130_fd_sc_hd__decap_8 FILLER_10_76 ();
 sky130_fd_sc_hd__decap_3 FILLER_10_93 ();
 sky130_ef_sc_hd__decap_12 FILLER_10_115 ();
 sky130_ef_sc_hd__decap_12 FILLER_10_127 ();
 sky130_fd_sc_hd__fill_1 FILLER_10_139 ();
 sky130_fd_sc_hd__decap_6 FILLER_10_141 ();
 sky130_fd_sc_hd__decap_8 FILLER_11_6 ();
 sky130_fd_sc_hd__fill_1 FILLER_11_14 ();
 sky130_fd_sc_hd__fill_1 FILLER_11_18 ();
 sky130_fd_sc_hd__decap_8 FILLER_11_22 ();
 sky130_fd_sc_hd__fill_2 FILLER_11_30 ();
 sky130_ef_sc_hd__decap_12 FILLER_11_40 ();
 sky130_fd_sc_hd__decap_4 FILLER_11_52 ();
 sky130_ef_sc_hd__decap_12 FILLER_11_57 ();
 sky130_fd_sc_hd__decap_4 FILLER_11_69 ();
 sky130_fd_sc_hd__fill_1 FILLER_11_73 ();
 sky130_fd_sc_hd__decap_3 FILLER_11_109 ();
 sky130_ef_sc_hd__decap_12 FILLER_11_122 ();
 sky130_ef_sc_hd__decap_12 FILLER_11_134 ();
 sky130_fd_sc_hd__fill_1 FILLER_11_146 ();
 sky130_fd_sc_hd__fill_1 FILLER_12_6 ();
 sky130_ef_sc_hd__decap_12 FILLER_12_29 ();
 sky130_fd_sc_hd__decap_8 FILLER_12_48 ();
 sky130_fd_sc_hd__fill_1 FILLER_12_56 ();
 sky130_fd_sc_hd__fill_1 FILLER_12_65 ();
 sky130_fd_sc_hd__decap_8 FILLER_12_76 ();
 sky130_fd_sc_hd__fill_1 FILLER_12_92 ();
 sky130_fd_sc_hd__fill_1 FILLER_12_101 ();
 sky130_fd_sc_hd__decap_8 FILLER_12_126 ();
 sky130_fd_sc_hd__fill_1 FILLER_12_134 ();
 sky130_fd_sc_hd__fill_2 FILLER_12_138 ();
 sky130_fd_sc_hd__decap_6 FILLER_12_141 ();
 sky130_fd_sc_hd__fill_2 FILLER_13_6 ();
 sky130_fd_sc_hd__decap_6 FILLER_13_32 ();
 sky130_fd_sc_hd__decap_3 FILLER_13_46 ();
 sky130_fd_sc_hd__decap_6 FILLER_13_60 ();
 sky130_fd_sc_hd__decap_8 FILLER_13_74 ();
 sky130_fd_sc_hd__fill_2 FILLER_13_82 ();
 sky130_fd_sc_hd__decap_4 FILLER_13_88 ();
 sky130_fd_sc_hd__fill_1 FILLER_13_111 ();
 sky130_fd_sc_hd__decap_4 FILLER_13_121 ();
 sky130_fd_sc_hd__fill_2 FILLER_13_145 ();
 sky130_ef_sc_hd__decap_12 FILLER_14_12 ();
 sky130_fd_sc_hd__decap_4 FILLER_14_24 ();
 sky130_fd_sc_hd__decap_4 FILLER_14_29 ();
 sky130_fd_sc_hd__fill_2 FILLER_14_49 ();
 sky130_fd_sc_hd__decap_6 FILLER_14_77 ();
 sky130_fd_sc_hd__fill_1 FILLER_14_83 ();
 sky130_fd_sc_hd__decap_8 FILLER_14_85 ();
 sky130_fd_sc_hd__fill_2 FILLER_14_93 ();
 sky130_ef_sc_hd__decap_12 FILLER_14_99 ();
 sky130_fd_sc_hd__fill_2 FILLER_14_111 ();
 sky130_ef_sc_hd__decap_12 FILLER_14_118 ();
 sky130_fd_sc_hd__decap_8 FILLER_14_130 ();
 sky130_fd_sc_hd__fill_2 FILLER_14_138 ();
 sky130_fd_sc_hd__fill_1 FILLER_15_3 ();
 sky130_fd_sc_hd__fill_2 FILLER_15_28 ();
 sky130_fd_sc_hd__fill_2 FILLER_15_54 ();
 sky130_ef_sc_hd__decap_12 FILLER_15_65 ();
 sky130_fd_sc_hd__fill_1 FILLER_15_77 ();
 sky130_fd_sc_hd__decap_3 FILLER_15_90 ();
 sky130_ef_sc_hd__decap_12 FILLER_15_99 ();
 sky130_fd_sc_hd__fill_1 FILLER_15_111 ();
 sky130_ef_sc_hd__decap_12 FILLER_15_113 ();
 sky130_ef_sc_hd__decap_12 FILLER_15_125 ();
 sky130_fd_sc_hd__decap_8 FILLER_15_137 ();
 sky130_fd_sc_hd__fill_2 FILLER_15_145 ();
 sky130_fd_sc_hd__fill_1 FILLER_16_3 ();
 sky130_fd_sc_hd__fill_1 FILLER_16_27 ();
 sky130_fd_sc_hd__fill_1 FILLER_16_36 ();
 sky130_fd_sc_hd__decap_8 FILLER_16_64 ();
 sky130_fd_sc_hd__fill_1 FILLER_16_85 ();
 sky130_fd_sc_hd__fill_1 FILLER_16_100 ();
 sky130_ef_sc_hd__decap_12 FILLER_16_104 ();
 sky130_fd_sc_hd__decap_6 FILLER_16_116 ();
 sky130_fd_sc_hd__fill_1 FILLER_16_122 ();
 sky130_ef_sc_hd__decap_12 FILLER_16_126 ();
 sky130_fd_sc_hd__fill_2 FILLER_16_138 ();
 sky130_fd_sc_hd__decap_6 FILLER_16_141 ();
 sky130_fd_sc_hd__decap_4 FILLER_17_26 ();
 sky130_fd_sc_hd__fill_1 FILLER_17_55 ();
 sky130_fd_sc_hd__decap_8 FILLER_17_57 ();
 sky130_fd_sc_hd__decap_3 FILLER_17_65 ();
 sky130_fd_sc_hd__fill_1 FILLER_17_74 ();
 sky130_fd_sc_hd__fill_2 FILLER_17_110 ();
 sky130_fd_sc_hd__fill_2 FILLER_17_133 ();
 sky130_fd_sc_hd__decap_3 FILLER_17_138 ();
 sky130_ef_sc_hd__decap_12 FILLER_18_6 ();
 sky130_fd_sc_hd__decap_8 FILLER_18_18 ();
 sky130_fd_sc_hd__fill_2 FILLER_18_26 ();
 sky130_fd_sc_hd__decap_8 FILLER_18_29 ();
 sky130_fd_sc_hd__fill_2 FILLER_18_37 ();
 sky130_fd_sc_hd__fill_1 FILLER_18_54 ();
 sky130_ef_sc_hd__decap_12 FILLER_18_63 ();
 sky130_fd_sc_hd__fill_1 FILLER_18_108 ();
 sky130_fd_sc_hd__decap_3 FILLER_18_117 ();
 sky130_fd_sc_hd__decap_6 FILLER_18_141 ();
 sky130_ef_sc_hd__decap_12 FILLER_19_6 ();
 sky130_ef_sc_hd__decap_12 FILLER_19_18 ();
 sky130_ef_sc_hd__decap_12 FILLER_19_30 ();
 sky130_fd_sc_hd__fill_1 FILLER_19_42 ();
 sky130_fd_sc_hd__fill_1 FILLER_19_48 ();
 sky130_fd_sc_hd__fill_1 FILLER_19_55 ();
 sky130_ef_sc_hd__decap_12 FILLER_19_65 ();
 sky130_fd_sc_hd__decap_4 FILLER_19_77 ();
 sky130_fd_sc_hd__fill_1 FILLER_19_81 ();
 sky130_fd_sc_hd__decap_8 FILLER_19_103 ();
 sky130_fd_sc_hd__fill_1 FILLER_19_111 ();
 sky130_ef_sc_hd__decap_12 FILLER_19_113 ();
 sky130_ef_sc_hd__decap_12 FILLER_19_125 ();
 sky130_fd_sc_hd__decap_4 FILLER_19_137 ();
 sky130_fd_sc_hd__fill_2 FILLER_20_3 ();
 sky130_fd_sc_hd__decap_3 FILLER_20_25 ();
 sky130_fd_sc_hd__decap_4 FILLER_20_29 ();
 sky130_fd_sc_hd__fill_1 FILLER_20_33 ();
 sky130_ef_sc_hd__decap_12 FILLER_20_65 ();
 sky130_fd_sc_hd__decap_6 FILLER_20_77 ();
 sky130_fd_sc_hd__fill_1 FILLER_20_83 ();
 sky130_fd_sc_hd__decap_4 FILLER_20_85 ();
 sky130_ef_sc_hd__decap_12 FILLER_20_100 ();
 sky130_ef_sc_hd__decap_12 FILLER_20_112 ();
 sky130_ef_sc_hd__decap_12 FILLER_20_124 ();
 sky130_fd_sc_hd__decap_4 FILLER_20_136 ();
 sky130_fd_sc_hd__decap_6 FILLER_20_141 ();
 sky130_ef_sc_hd__decap_12 FILLER_21_27 ();
 sky130_fd_sc_hd__decap_6 FILLER_21_60 ();
 sky130_fd_sc_hd__fill_1 FILLER_21_66 ();
 sky130_fd_sc_hd__decap_4 FILLER_21_70 ();
 sky130_fd_sc_hd__fill_1 FILLER_21_74 ();
 sky130_fd_sc_hd__fill_2 FILLER_21_82 ();
 sky130_ef_sc_hd__decap_12 FILLER_21_98 ();
 sky130_fd_sc_hd__fill_2 FILLER_21_110 ();
 sky130_ef_sc_hd__decap_12 FILLER_21_113 ();
 sky130_ef_sc_hd__decap_12 FILLER_21_125 ();
 sky130_fd_sc_hd__decap_8 FILLER_21_137 ();
 sky130_fd_sc_hd__fill_2 FILLER_21_145 ();
 sky130_ef_sc_hd__decap_12 FILLER_22_3 ();
 sky130_fd_sc_hd__fill_1 FILLER_22_15 ();
 sky130_fd_sc_hd__decap_6 FILLER_22_22 ();
 sky130_fd_sc_hd__decap_6 FILLER_22_29 ();
 sky130_fd_sc_hd__fill_1 FILLER_22_35 ();
 sky130_fd_sc_hd__decap_4 FILLER_22_79 ();
 sky130_fd_sc_hd__fill_1 FILLER_22_83 ();
 sky130_ef_sc_hd__decap_12 FILLER_22_105 ();
 sky130_ef_sc_hd__decap_12 FILLER_22_117 ();
 sky130_fd_sc_hd__decap_8 FILLER_22_129 ();
 sky130_fd_sc_hd__decap_3 FILLER_22_137 ();
 sky130_fd_sc_hd__decap_6 FILLER_22_141 ();
 sky130_ef_sc_hd__decap_12 FILLER_23_3 ();
 sky130_ef_sc_hd__decap_12 FILLER_23_15 ();
 sky130_ef_sc_hd__decap_12 FILLER_23_27 ();
 sky130_fd_sc_hd__decap_6 FILLER_23_39 ();
 sky130_fd_sc_hd__fill_1 FILLER_23_45 ();
 sky130_fd_sc_hd__decap_6 FILLER_23_49 ();
 sky130_fd_sc_hd__fill_1 FILLER_23_55 ();
 sky130_ef_sc_hd__decap_12 FILLER_23_57 ();
 sky130_ef_sc_hd__decap_12 FILLER_23_69 ();
 sky130_fd_sc_hd__decap_6 FILLER_23_81 ();
 sky130_ef_sc_hd__decap_12 FILLER_23_90 ();
 sky130_fd_sc_hd__decap_8 FILLER_23_102 ();
 sky130_fd_sc_hd__fill_2 FILLER_23_110 ();
 sky130_ef_sc_hd__decap_12 FILLER_23_113 ();
 sky130_ef_sc_hd__decap_12 FILLER_23_125 ();
 sky130_fd_sc_hd__decap_8 FILLER_23_137 ();
 sky130_fd_sc_hd__fill_2 FILLER_23_145 ();
 sky130_ef_sc_hd__decap_12 FILLER_24_3 ();
 sky130_ef_sc_hd__decap_12 FILLER_24_15 ();
 sky130_fd_sc_hd__fill_1 FILLER_24_27 ();
 sky130_ef_sc_hd__decap_12 FILLER_24_29 ();
 sky130_fd_sc_hd__decap_4 FILLER_24_41 ();
 sky130_fd_sc_hd__decap_8 FILLER_24_48 ();
 sky130_fd_sc_hd__fill_2 FILLER_24_57 ();
 sky130_fd_sc_hd__decap_4 FILLER_24_62 ();
 sky130_fd_sc_hd__decap_8 FILLER_24_72 ();
 sky130_fd_sc_hd__fill_1 FILLER_24_83 ();
 sky130_ef_sc_hd__decap_12 FILLER_24_85 ();
 sky130_ef_sc_hd__decap_12 FILLER_24_97 ();
 sky130_fd_sc_hd__decap_3 FILLER_24_109 ();
 sky130_ef_sc_hd__decap_12 FILLER_24_113 ();
 sky130_ef_sc_hd__decap_12 FILLER_24_125 ();
 sky130_fd_sc_hd__decap_3 FILLER_24_137 ();
 sky130_fd_sc_hd__decap_6 FILLER_24_141 ();
endmodule
