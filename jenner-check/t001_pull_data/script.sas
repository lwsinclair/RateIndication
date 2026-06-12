/* Pull Data */

/* Load policy data for rate indication analysis */
data rate_indication;
    infile datalines dsd;
    length policy_id $5 class_code $2 territory $2;
    input policy_id $ class_code $ earned_premium losses exposure territory $;
    datalines;
P0001,A1,1200,450,1.0,01
P0002,A1,1100,0,1.0,01
P0003,B2,950,820,1.0,02
P0004,A1,1300,200,1.0,01
P0005,B2,870,0,1.0,02
P0006,C3,2100,1800,1.0,03
P0007,A1,1150,0,1.0,01
P0008,B2,980,600,1.0,02
P0009,C3,2200,0,1.0,03
P0010,A1,1050,350,1.0,01
P0011,B2,920,780,1.0,02
P0012,C3,1950,1200,1.0,03
P0013,A1,1180,0,1.0,01
P0014,B2,860,0,1.0,02
P0015,C3,2050,900,1.0,03
P0016,A1,1220,550,1.0,01
P0017,B2,940,400,1.0,02
P0018,C3,1990,0,1.0,03
P0019,A1,1090,0,1.0,01
P0020,B2,905,860,1.0,02
;
run;

/* Summarize by class code */
proc means data=rate_indication n sum mean nway;
    class class_code;
    var earned_premium losses exposure;
    output out=class_summary
        n=policy_count
        sum(earned_premium)=total_premium
        sum(losses)=total_losses
        sum(exposure)=total_exposure;
run;

/* Print the pulled data */
proc print data=rate_indication (obs=10) noobs;
    title "Rate Indication - Policy Data";
    var policy_id class_code earned_premium losses exposure territory;
run;

proc print data=class_summary noobs;
    title "Rate Indication - Summary by Class";
    var class_code policy_count total_premium total_losses total_exposure;
run;
