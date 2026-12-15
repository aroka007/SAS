* Mock data standing in for the four .xlsx workbooks (asia, europe, usa, carspec);
data asia;
  length MAKE $13 MODEL $39 TYPE $8 ORIGIN $8 DRIVETRAIN $8;
  infile datalines dsd dlm='|' truncover;
  input MAKE $ MODEL $ TYPE $ ORIGIN $ DRIVETRAIN $ MSRP Invoice;
  datalines;
Acura|ACU107 4dr SUV|SUV|Asia|All|54173|49297
Acura|ACU114 4dr Sports|Sports|Asia|Front|26112|23761
Honda|HON247 5dr Wagon|Wagon|Asia|Front|40080|36472
Honda|HON254 4dr Sedan|Sedan|Asia|Front|42383|38568
Hyundai|HYU275 4dr SUV|SUV|Asia|Rear|49648|45179
Hyundai|HYU282 5dr Sports|Sports|Asia|Front|49559|45098
Infiniti|INF289 4dr Sports|Sports|Asia|All|34507|31401
Infiniti|INF296 2dr Wagon|Wagon|Asia|Rear|53002|48231
Isuzu|ISU303 5dr Wagon|Wagon|Asia|Front|38972|35464
Isuzu|ISU310 4dr Sedan|Sedan|Asia|Front|46330|42160
Kia|KIA345 5dr Sports|Sports|Asia|Rear|42725|38879
Kia|KIA352 2dr Wagon|Wagon|Asia|Rear|51987|47308
Lexus|LEX373 4dr Sedan|Sedan|Asia|Rear|50096|45587
Lexus|LEX380 4dr SUV|SUV|Asia|Front|38142|34709
Mazda|MAZ415 4dr Wagon|Wagon|Asia|Rear|33738|30701
Mazda|MAZ422 5dr Sedan|Sedan|Asia|All|45651|41542
Mitsubishi|MIT457 2dr Sports|Sports|Asia|Rear|51352|46730
Mitsubishi|MIT464 5dr Wagon|Wagon|Asia|Rear|48970|44562
Nissan|NIS471 4dr Wagon|Wagon|Asia|Front|37803|34400
Nissan|NIS478 2dr Sedan|Sedan|Asia|All|28489|25924
Scion|SCI555 4dr SUV|SUV|Asia|All|27660|25170
Scion|SCI562 2dr Sports|Sports|Asia|All|40195|36577
Subaru|SUB569 4dr Sports|Sports|Asia|Front|43038|39164
Subaru|SUB576 2dr Wagon|Wagon|Asia|Rear|35901|32669
Suzuki|SUZ583 2dr Wagon|Wagon|Asia|Rear|43684|39752
Suzuki|SUZ590 4dr Sedan|Sedan|Asia|Rear|55298|50321
Toyota|TOY597 5dr Sedan|Sedan|Asia|Rear|46372|42198
Toyota|TOY604 4dr SUV|SUV|Asia|Front|24763|22534
;
run;
data europe;
  length MAKE $13 MODEL $39 TYPE $8 ORIGIN $8 DRIVETRAIN $8;
  infile datalines dsd dlm='|' truncover;
  input MAKE $ MODEL $ TYPE $ ORIGIN $ DRIVETRAIN $ MSRP Invoice;
  datalines;
Audi|AUD121 2dr Sports|Sports|Euro|All|54686|49764
Audi|AUD128 2dr Wagon|Wagon|Euro|Front|44173|40197
BMW|BMW135 4dr Wagon|Wagon|Euro|Front|30470|27727
BMW|BMW142 4dr Sedan|Sedan|Euro|Rear|42073|38286
Jaguar|JAG317 2dr Sedan|Sedan|Euro|Rear|49400|44954
Jaguar|JAG324 4dr SUV|SUV|Euro|Rear|35330|32150
Land Rover|LAN359 2dr Wagon|Wagon|Euro|All|49327|44887
Land Rover|LAN366 4dr Sedan|Sedan|Euro|Front|42899|39038
MINI|MIN401 5dr Sports|Sports|Euro|All|39375|35831
MINI|MIN408 2dr Wagon|Wagon|Euro|Rear|54588|49675
Mercedes-B|MER429 4dr Sedan|Sedan|Euro|Front|55554|50554
Mercedes-B|MER436 2dr SUV|SUV|Euro|Rear|41642|37894
Porsche|POR513 4dr Sports|Sports|Euro|All|47651|43362
Porsche|POR520 4dr Wagon|Wagon|Euro|Front|29881|27191
Saab|SAA527 4dr Wagon|Wagon|Euro|Front|28254|25711
Saab|SAA534 2dr Sedan|Sedan|Euro|Front|45460|41368
Volkswagen|VOL611 2dr SUV|SUV|Euro|Rear|39534|35975
Volkswagen|VOL618 2dr Sports|Sports|Euro|Rear|51542|46903
Volvo|VOL625 4dr Sports|Sports|Euro|All|51617|46971
Volvo|VOL632 2dr Wagon|Wagon|Euro|All|53995|49135
;
run;
data usa;
  length MAKE $13 MODEL $39 TYPE $8 ORIGIN $8 DRIVETRAIN $8;
  infile datalines dsd dlm='|' truncover;
  input MAKE $ MODEL $ TYPE $ ORIGIN $ DRIVETRAIN $ MSRP Invoice;
  datalines;
Buick|BUI149 4dr Sedan|Sedan|USA|Rear|53325|48525
Buick|BUI156 5dr SUV|SUV|USA|Rear|36413|33135
Cadillac|CAD163 5dr SUV|SUV|USA|Rear|29314|26675
Cadillac|CAD170 5dr Sports|Sports|USA|All|29303|26665
Chevrolet|CHE177 4dr Sports|Sports|USA|All|47740|43443
Chevrolet|CHE184 4dr Wagon|Wagon|USA|Front|29022|26410
Chrysler|CHR191 5dr Wagon|Wagon|USA|Rear|37702|34308
Chrysler|CHR198 5dr Sedan|Sedan|USA|All|53159|48374
Dodge|DOD205 4dr Sedan|Sedan|USA|All|32032|29149
Dodge|DOD212 4dr SUV|SUV|USA|Front|39390|35844
Ford|FOR219 2dr SUV|SUV|USA|Rear|42040|38256
Ford|FOR226 5dr Sports|Sports|USA|Front|28989|26379
GMC|GMC233 2dr Sports|Sports|USA|Rear|24131|21959
GMC|GMC240 5dr Wagon|Wagon|USA|Rear|33073|30096
Hummer|HUM261 4dr Sedan|Sedan|USA|Rear|57786|52585
Hummer|HUM268 4dr SUV|SUV|USA|Rear|46221|42061
Jeep|JEE331 2dr SUV|SUV|USA|All|56718|51613
Jeep|JEE338 4dr Sports|Sports|USA|All|40440|36800
Lincoln|LIN387 5dr SUV|SUV|USA|Front|34011|30950
Lincoln|LIN394 5dr Sports|Sports|USA|Front|36669|33368
Mercury|MER443 4dr SUV|SUV|USA|Front|52632|47895
Mercury|MER450 4dr Sports|Sports|USA|Rear|35556|32355
Oldsmobile|OLD485 4dr Sedan|Sedan|USA|Rear|30776|28006
Oldsmobile|OLD492 2dr SUV|SUV|USA|Front|57021|51889
Pontiac|PON499 5dr SUV|SUV|USA|Front|35914|32681
Pontiac|PON506 4dr Sports|Sports|USA|Rear|35364|32181
Saturn|SAT541 2dr Sedan|Sedan|USA|Front|45685|41573
Saturn|SAT548 4dr SUV|SUV|USA|Front|34073|31006
;
run;
data carspec;
  length MAKE $13 MODEL $39;
  infile datalines dsd dlm='|' truncover;
  input MAKE $ MODEL $ EngineSize Cylinders Horsepower MPG_City MPG_Highway Weight Wheelbase Length;
  datalines;
Acura|ACU107 4dr SUV|5.3|12|363|16|27|3823|113|163
Acura|ACU114 4dr Sports|1.6|4|143|24|36|2792|108|163
Audi|AUD121 2dr Sports|5.3|12|378|20|28|4097|96|174
Audi|AUD128 2dr Wagon|3.7|10|250|23|28|3419|113|179
BMW|BMW135 4dr Wagon|1.8|6|164|28|32|2740|113|163
BMW|BMW142 4dr Sedan|3.4|8|258|24|32|3390|106|179
Buick|BUI149 4dr Sedan|4.7|12|317|21|29|3642|123|181
Buick|BUI156 5dr SUV|2.6|8|180|23|32|2968|99|191
Cadillac|CAD163 5dr SUV|1.6|4|120|26|34|2863|114|191
Cadillac|CAD170 5dr Sports|1.7|6|127|24|32|2749|118|204
Chevrolet|CHE177 4dr Sports|4.1|10|294|20|27|3548|125|189
Chevrolet|CHE184 4dr Wagon|2.1|6|153|25|32|2995|118|175
Chrysler|CHR191 5dr Wagon|3.0|8|231|24|34|3081|103|168
Chrysler|CHR198 5dr Sedan|4.9|12|331|20|27|3879|99|165
Dodge|DOD205 4dr Sedan|2.0|6|154|24|34|2716|104|160
Dodge|DOD212 4dr SUV|3.1|8|229|25|33|3362|115|203
Ford|FOR219 2dr SUV|3.3|8|253|23|29|3339|110|200
Ford|FOR226 5dr Sports|1.7|6|126|24|34|2717|114|163
GMC|GMC233 2dr Sports|1.4|4|113|28|33|2786|97|173
GMC|GMC240 5dr Wagon|2.0|6|156|26|32|2887|98|191
Honda|HON247 5dr Wagon|3.4|8|243|22|31|3215|110|204
Honda|HON254 4dr Sedan|3.5|8|243|24|29|3475|119|193
Hummer|HUM261 4dr Sedan|5.4|12|349|17|27|3965|119|174
Hummer|HUM268 4dr SUV|4.0|10|299|20|29|3469|111|191
Hyundai|HYU275 4dr SUV|4.4|10|285|19|31|3645|125|182
Hyundai|HYU282 5dr Sports|4.7|12|324|17|27|3787|110|172
Infiniti|INF289 4dr Sports|2.2|6|191|25|31|2776|121|202
Infiniti|INF296 2dr Wagon|5.1|12|338|18|25|3977|120|206
Isuzu|ISU303 5dr Wagon|3.3|8|223|20|30|3220|113|189
Isuzu|ISU310 4dr Sedan|3.9|10|292|23|32|3579|99|161
Jaguar|JAG317 2dr Sedan|4.7|12|308|18|27|3870|95|176
Jaguar|JAG324 4dr SUV|2.6|8|191|26|33|3208|121|168
Jeep|JEE331 2dr SUV|5.1|12|348|19|29|3967|99|194
Jeep|JEE338 4dr Sports|3.5|8|231|20|30|3430|100|169
Kia|KIA345 5dr Sports|3.9|10|261|23|32|3621|112|190
Kia|KIA352 2dr Wagon|5.0|12|323|17|26|3827|111|188
Land Rover|LAN359 2dr Wagon|4.5|10|294|22|31|3761|111|172
Land Rover|LAN366 4dr Sedan|3.3|8|252|24|31|3383|124|195
Lexus|LEX373 4dr Sedan|4.8|12|316|20|28|3847|97|202
Lexus|LEX380 4dr SUV|3.2|8|225|22|30|3261|103|168
Lincoln|LIN387 5dr SUV|2.3|6|164|23|32|3012|117|187
Lincoln|LIN394 5dr Sports|2.8|8|200|23|30|3156|105|195
MINI|MIN401 5dr Sports|3.2|8|213|24|31|3302|111|164
MINI|MIN408 2dr Wagon|5.4|12|358|18|25|3885|123|209
Mazda|MAZ415 4dr Wagon|2.5|6|178|23|35|3091|124|192
Mazda|MAZ422 5dr Sedan|4.3|10|283|19|30|3611|123|164
Mercedes-B|MER429 4dr Sedan|5.2|12|372|20|26|3811|97|176
Mercedes-B|MER436 2dr SUV|3.3|8|239|24|30|3422|96|193
Mercury|MER443 4dr SUV|5.2|12|342|17|27|3900|115|179
Mercury|MER450 4dr Sports|2.6|8|208|22|32|2999|96|160
Mitsubishi|MIT457 2dr Sports|4.4|10|319|19|30|3599|98|202
Mitsubishi|MIT464 5dr Wagon|4.1|10|300|19|28|3604|105|172
Nissan|NIS471 4dr Wagon|3.1|8|228|21|31|3100|108|170
Nissan|NIS478 2dr Sedan|1.7|6|146|25|34|2870|96|189
Oldsmobile|OLD485 4dr Sedan|2.0|6|168|25|36|2711|105|175
Oldsmobile|OLD492 2dr SUV|5.4|12|363|16|27|3943|107|165
Pontiac|PON499 5dr SUV|2.5|6|182|22|33|3002|121|165
Pontiac|PON506 4dr Sports|3.0|8|202|23|31|3241|97|197
Porsche|POR513 4dr Sports|4.1|10|304|21|28|3602|104|206
Porsche|POR520 4dr Wagon|1.6|4|148|28|36|2797|113|161
Saab|SAA527 4dr Wagon|1.7|6|124|27|35|2679|112|163
Saab|SAA534 2dr Sedan|4.0|10|275|22|28|3620|118|192
Saturn|SAT541 2dr Sedan|4.1|10|270|20|28|3645|118|208
Saturn|SAT548 4dr SUV|2.3|6|187|25|33|3061|119|162
Scion|SCI555 4dr SUV|1.7|6|131|26|36|2780|113|168
Scion|SCI562 2dr Sports|3.4|8|255|21|32|3309|104|205
Subaru|SUB569 4dr Sports|3.3|8|247|22|29|3199|124|190
Subaru|SUB576 2dr Wagon|2.6|8|180|25|31|3167|124|173
Suzuki|SUZ583 2dr Wagon|3.8|10|257|20|32|3572|121|200
Suzuki|SUZ590 4dr Sedan|5.0|12|343|20|26|3818|100|160
Toyota|TOY597 5dr Sedan|4.2|10|297|20|30|3590|105|167
Toyota|TOY604 4dr SUV|1.4|4|125|24|35|2715|103|183
Volkswagen|VOL611 2dr SUV|3.0|8|237|23|30|3079|103|166
Volkswagen|VOL618 2dr Sports|4.8|12|326|20|30|3710|105|172
Volvo|VOL625 4dr Sports|4.6|12|323|21|27|3582|118|165
Volvo|VOL632 2dr Wagon|5.2|12|358|18|28|3996|96|195
;
run;


* Concatenation;
data allregion;
	length MAKE $13 MODEL $39;
	set asia europe usa;
run;

* Merge;
proc sort data=allregion;
	by MAKE MODEL;
run;

proc sort data=carspec;
	by MAKE MODEL;
run;

data cars;
	merge allregion carspec;
	by MAKE MODEL;
run;


* investigate the categorical variables;
proc freq data=cars;
	tables MAKE TYPE Origin DriveTrain;
run;




*************************************************;
data prepare;
	set cars;
* extract the number of doors;
	label Noofdr = "Number of doors";
	* method 1;
	/*if find(MODEL, "1dr") then Noofdr = 1;
	else if find(MODEL, "2dr") then Noofdr = 2;
	else if find(MODEL, "3dr") then Noofdr = 3;
	else if find(MODEL, "4dr") then Noofdr = 4;
	else if find(MODEL, "5dr") then Noofdr = 5;*/
	* method 2;
	if find(MODEL, "dr") and not find(MODEL, "dra") then do;
		Noofdr = input(substr(MODEL, find(MODEL, "dr") - 2, 2), best.);
	end;
* Fuel economy;
	Fuel_eco = MPG_City * .55 + MPG_Highway * .45;


* Make dummies for each make - This is only when you want to account for the make, because there are so many makes and makes the regression complex;
	array _charval (38) $200 _temporary_ ("Acura" "Audi" "BMW" "Buick" "Cadillac" "Chevrolet" "Chrysler" "Dodge" "Ford" "GMC"
						"Honda" "Hummer" "Hyundai" "Infiniti" "Isuzu" "Jaguar" "Jeep" "Kia" "Land Rover"
						"Lexus" "Lincoln" "MINI" "Mazda" "Mercedes-B" "Mercury" "Mitsubishi" "Nissan"
						"Oldsmobile" "Pontiac" "Porsche" "Saab" "Saturn" "Scion" "Subaru" "Suzuki" "Toyota"
						"Volkswagen" "Volvo");

	array _var (*) Acura Audi BMW Buick Cadillac Chevrolet Chrysler Dodge Ford GMC 
					Honda Hummer Hyundai Infiniti Isuzu Jaguar Jeep Kia Land_Rover 
					Lexus Lincoln MINI Mazda Mercedes Mercury Mitsubishi Nissan
					Oldsmobile Pontiac Porsche Saab Saturn Scion Subaru Suzuki Toyota
					Volkswagen Volvo;

	do i = 1 to dim(_var);
		if MAKE = _charval(i) then _var(i) = 1;
		else _var(i) = 0;
	end;

* Make dummies for Type;
	array _type (6) $200 _temporary_ ("Hybrid" "SUV" "Sedan" "Sports" "Truck" "Wagon");
	array _typevar (6) Hybrid SUV Sedan Sports Truck Wagon;
	do i = 1 to 6;
		if TYPE = _type(i) then _typevar(i) = 1;
		else _typevar(i) = 0;
	end;

* Make dummies for origin;
	array _origin (3) $200 _temporary_ ("Asia" "Euro" "USA");
	array _origvar (3) Asia Euro USA;
	do i = 1 to 3;
		if ORIGIN = _origin(i) then _origvar(i) = 1;
		else _origvar(i) = 0;
	end;

* Make dummies for DriveTrain;
	array _DriveTrain (3) $200 _temporary_ ("All" "Front" "Rear");
	array _DTvar (3) ALL FRONT REAR;
	do i = 1 to 3;
		if DriveTrain = _DriveTrain(i) then _DTvar(i) = 1;
		else _DTvar(i) = 0;
	end;	
	drop i;
run;


* First we include every variable;
proc reg data=prepare;
model MSRP = EngineSize -- REAR;
run;
quit;
* Comment: turn out that we do not have enough number of observations so parameters with DF=B are biased;

* Try out the make first;
proc reg data=prepare;
model MSRP = Acura -- Volvo;
run;
quit;
