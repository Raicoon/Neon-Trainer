-- NEON Trainer 3.5.0 von Raicoon für VISE (ab 1.0.1): deutsches Mod-Menü für den Story-Modus von GTA VI.
-- Diese Datei, neon-teile.luau, neon-kleidung.luau und neon-waffen.luau gehören in den Ordner "scripts" neben vise.ini.
-- POS1 öffnet und schließt das Menü, ENDE schaltet No-Clip um. Die Tasten lassen sich hier ändern:
local KEY_MENU, KEY_NOCLIP = "HOME", "END"
local ui = vise.ui
local input = vise.input
if not vise.native.available()then
vise.log("NEON Trainer: keine Spielfunktionen verfügbar")
return
end
-- Name, Nummer und Signatur jeder benutzten Spielfunktion (Build 1.0.2.1, aus der GTA VI NativeDB, CC BY 4.0)
local NATIVES={}
for name,line in{
a0="0x5729033625EDA6F2 ->b",
a1="0x904F5A6D023F2080 i32,h,v3,b->",
a4="0x14AA6AA9FA4BE224 i32->",
a7="0xF467A691A6ACDFDF ->v3",
a2="0xD81D29F467466460 u32,v3,v3,f32,b,i32->i32",
a3="0x2802AEBAB1981F49 i32,b->",
a5="0x89B028FBEAC52BA8 i32->b",
a6="0x13D4BE90ACAD1FDA ->v3",
a7="0xF467A691A6ACDFDF ->v3",
a8="0xA7D6A859FDAD2D4A i32->v3",
a9="0x3AC92C60BBEA0759 i32->b",
aA="0x1B6BD1B0CCD7EE98 b,b,i32,b,b,i32->",
aB="0x9EC7FF3778D6A435 i32,b->",
aC="0x611B6219061182BE i32,v3,b->",
aD="0x77262BD6D89991A6 i32,f32->",
aE="0xF52878E69C20597E i32,v3,i32,b->",
aF="0x3D4E6E6637D30DF7 ->i32",
aG="0x6D40C881B2E5A6F3 b,b->",
aH="0x04D21127C5AD3A60 i32,i32,i32,b->",
aI="0xCCC0F63B0EA170A2 h,i32,v3,v3,i32,b,b,b,b,b->",
aJ="0x42E65B68B32C7387 buf->",
aK="0xD1F0E9882BD42914 h->b",
aL="0x294E68AB82610485 h,b->",
aM="0xF0BA562555D0522C h->b",
aN="0x6C660BB25792A0F9 h,b->v3",
aO="0xA44F6468DBED263F h->v3",
aP="0x91D0AAF83DCF226A h->f32",
aQ="0x158C3F087DC97878 h->i32",
aR="0x92E8F3C3EA28A89F h,b->i32",
aS="0x6DEF2C9A2589560C h->u64",
aT="0x492847A4521D779D h->u32",
aU="0x3CD34B701F635079 h,i32->v3",
aV="0x5ACC207E04945AEF h->f32",
aW="0x4F1ED7B7E7660CD7 h,v3->v3",
aX="0xAD4630A3414E9FF6 h->b",
aY="0x5C8A0210F5D85AB9 h->b",
aZ="0xD225B15A307E896E h->b",
b0="0xA03313B33C26950B h->b",
b1="0x18AFB44582A4E077 h->b",
b2="0xB88626548BB4610B h->",
b3="0xE2618458F20896D4 h,i32,b->",
b4="0xF7D1A79123E63D77 h,b,b->",
b5="0xE9D4698BB68E2D07 buf->",
b6="0x46F179E0F2F92ADD h,b->",
b7="0xF6BAC47309907DF6 h,b,b,b->",
b8="0xB7EC78A51FA7F137 h,b,b->",
b9="0x53E25C7ADC65CCAE h,v3,b,b,b,f32->",
bA="0x09931CBB0403BB8C h,b->",
bB="0x5EF7C058F31248D7 h,b->",
bC="0xBA3B9AE430D463F9 h,f32->",
bD="0x742054EA53D89812 h,i32,h,b,b->",
bE="0x3BD903475A3C78C9 h,b->",
bF="0x7DDC3C721FC840F9 h,h,b->",
bG="0x0121BBE16337CEB2 h,v3,i32,b->",
bH="0x91692E90E3664484 h,v3->",
bI="0x37B27ED0E86B4B03 h,b->",
bJ="0x18DF83E9A16B15F6 h->",
bK="0xF9ACE1E1A64A83B4 v3,f32,i32,i32->i32",
bL="0x6256DACF8290A709 v3,i32,f32,b,b,f32->",
bM="0x5BB297DD3B238BE7 h,f32,i32,i32->",
bN="0x29CB6E04F1C0B50D ->",
bO="0x953D811632D7B1D0 b->",
bP="0xF206D80B2D261FB3 v3,i32,i32,i32,f32,f32->",
bQ="0x3374F13934AF2850 v3,buf,buf->b",
bR="0x6C1D4C2C58FAC6BD ->i32",
bS="0xFD6FD4BF7921A605 v3,f32->",
bT="0x359DC497784A6FA1 v3,f32->",
bU="0x2F40D851A5AE175E b->",
bV="0x3AB3C0C80248B363 f32->",
bW="0xC9A1158E603136A2 b->",
bX="0xDF6B189FEBC2F881 u32->",
cA="0x3954A11BDFD4E440 ->b",
bY="0xE51744387071BD00 b->",
bZ="0xA89B909E4BE89767 h->i32",
c0="0xA6086093FE83E4CE i32->b",
c1="0xE7A37576779202C1 i32,u64,u32,u32,buf->b",
c2="0x33E80177B03DA5B6 h,h,b->b",
c3="0x5C09919CEC2DCB5D h->i32",
c4="0x4023EC4D016F5443 u32,buf->b",
c5="0xCCDFF9A55E50E9F7 b->i32",
c6="0xEFAB646D8ED43960 i32->",
c7="0xF05489EDD8A5D1D3 i32,i32->i32",
c8="0x539FE756AA0D1C8A i32->i32",
cB="0x3C0878C4D64CF2F8 ->v3",
cC="0x15882A4EC477D569 v3,f32,u64->",
cD="0xECE1B51627A201A3 ->",
cE="0xAEF05F7FC9624A4D ->",
cF="0x030EFF3E882056A7 ->i32",
cG="0xEB31C3C7A18DFDD6 ->f32",
cH="0x9CE61954D5D63565 v3,buf,buf->b",
cI="0x2FAB58182347222A u64,buf,buf->",
cX="0x469B4D7149A5CD26 i32->",
cJ="0xAF7AB7A9697D509F f32->",
cK="0x01F6A4A5A6E8B0E5 u32,b,b,b,f32,i32,b->",
cL="0xA0A82DD5D52BBF6E f32->",
cM="0x23FB56602FF3D27D f32->",
cN="0xA117AF47CF2C2E11 ->",
cO="0xB50C7619AE6B8700 h,i32->b",
cP="0xAFA09F8BEEEE7FB7 i32->h",
cQ="0xBF98232BC004EAAC i32->h",
cR="0xE8C8E64C1A873751 i32->h",
cS="0xFCB8DFE9665755DB h->b",
cT="0x702229C7017811F7 i32,u64->b",
cU="0x8D7FC24751107432 i32->",
cV="0xE046A2B252AF148F i32,u32->b",
cW="0xF3C87E2F9F2FF6B1 ->i32",
cY="0xCC3E4B57B7CE42AB h,f32->",
cZ="0xF863094301664992 i32,u32,b->",
d0="0xACD84A9C13C36472 i32,u32->f32",
d1="0x34DBCCABDC3002B3 v3,buf,buf,i32,f32,b->b",
d2="0x5A5BA7E8701DD98A h->",
d3="0x597BAD5A9A7A26AA h->",
d4="0x255BC181638DF889 h->",
d5="0xF011E5C26FC8F141 i32->h",
d6="0x58807E9B3CC54789 v3,f32,b,b,buf,b,b,b,b->b",
d7="0x4B18598A0E9D1ECC h->h",
d8="0x9D26A0FB82422FB7 h->u32",
d9="0xE5D157829F6B52FE h,b->h",
dA="0xF06B837EB8A6338C ->",
dB="0x0E3B205C046D5EFD h->b",
dC="0xE2DA35F466854298 h,b,b,b->b",
dD="0x9959D871B7A60E03 h,h->b",
dE="0xFF5F4068312543A6 h->b",
dF="0x8B7745B99260A055 h->b",
dG="0xA7E3A4AAB81B1688 h->b",
dH="0x32F80E5ECB9E97D7 h->b",
dI="0x124601077D955A79 h->b",
dJ="0x04EB943D128BFF80 h->",
dK="0x9268240B607556B2 h,b->",
dL="0xFDB2AC92EFD1974D b->",
dM="0xFBD03A3C4E6A0057 h,f32->",
dN="0x35EFB1C358CE09F7 h,f32->",
dO="0xF15B4D68212A50A5 h,f32->",
dP="0x73011B1BBEFD387A h,f32->",
dQ="0xE2B62149851047A3 h,i32->",
dR="0xAB9A0431D587E69F h,h,b->",
dS="0x9A24CE4A60CB7F01 h,h->",
dT="0xE4B883B7859ACA96 h,i32->",
dU="0xA95AB1D54ED7C88F h,b->",
dV="0xC94D0257389DD3F2 h,i32->",
dW="0xF86A1FE660886B8C h,i32,b->",
dX="0x40BE3B9CE6EC01B3 h,i32,b->",
dY="0x20E10293D13ADD21 f32->",
dZ="0x61E3F9C208A4F29D h,h,i32->",
e0="0xF043FD1068E2C789 h,b->",
e1="0xBD882D146BFE0D2D h,f32->",
e2="0x5AF5C62EF7A407F0 h,f32->",
e3="0x7D62226D37F58B53 h,u32->",
e4="0x5E3FC76785AA9EBC f32->",
e6="0x213B0A1D34B279B2 h->",
e5="0x61911F28A157AEF7 b,b,b->",
e7="0xD4074D363491668F h,f32,i32,b->",
e8="0x9B2B5774602469A3 h,i32->f32",
e9="0x76405DE098A97F2F h,f32->",
eA="0x7A276DB410A5C2DD h,f32->",
eB="0xC5754B5BCBA36066 h,f32->",
eC="0x1DF591DA54F2AAC0 f32->",
eD="0x44C88ED01F49E127 h->",
eE="0x6D738559B1B46693 h->",
eF="0xF47CF152597E83EE i32,buf->b",
eG="0x1D4867B52FB3052E ->i32",
eH="0xF4F4E615D069188D ->h",
eI="0x26A8372BB81C7A4F ->i32",
eJ="0xB41E31626C906982 i32->b",
eK="0x6471F11FF69D8A77 ->h",
eL="0xD0E214F52A3E6759 h->",
eM="0x76DA47ADCB9CF589 h,b->",
eN="0x11DC91E6D75B42D3 i32->",
eO="0xD9EE36D7A7D55161 i32,b,i32->",
eQ="0x3CDC5451252F7504 h,b->",
eR="0x8C63A2329E25363C h,i32,f32,b,b->",
eT="0xCB46515410D66217 h,i32->f32",
eP="0x88C97E5E37D82C5F h,i32->",
eS="0x0AB768C90340657C i32,h,b,b,b->b",
eU="0xF646A4510EBC893F i32,b->",
eV="0xC450180DA3DD9F1F ->",
c9="0xC6E004E4798B2EC7 h,b->",
eW="0xAEF704E212175383 i32,buf,buf,buf,buf,b->u32",
eX="0x5CE1AA79C886F927 v3,v3,i32,h,i32->i32",
eY="0x1B6C104179335083 ->",
eZ="0x622A2E49ED7C4747 u64->b",
f0="0x903D65451CCA559A f32->",
f1="0x9D5FCC36F5C8DF0E v3->",
f2="0x9DB903CF05D701C5 u64->",
f3="0x99BABF1DDA091077 v3,v3->",
f4="0xD742B065B5269106 u64->",
f5="0xE9500D321E10C3ED h,b,b->",
f6="0x834CDF67555CB075 h,b,b->",
f7="0x82CE26F7A3647B42 h,f32->",
f8="0x827750982531E41C h,u32->",
f9="0xF8453B7B0E991B7B h,h,u32,i32,i32,i32->",
fA="0x14F2E77D95F8EDBA h,h,i32,f32,f32->",
fB="0x865806EF0D154CE6 h,i32,h,i32,i32->",
fC="0x126CE6A66E641EC1 h,i32->",
fD="0xEDD6EAB0ADB4ABC9 h,u32,i32,b,u32,f32,b->",
fE="0x9A6288581D5D55D0 h,h,v3,f32,i32,u32,i32,f32,f32->",
fF="0x62CC82FFB7FEBD6A h,h,f32,u32,b->",
fG="0x04EFA25D0FEF70FE h,v3,f32,i32,i32,f32,f32->",
fH="0x8F49AC9944BF22DD h,i32->h",
fI="0xC69FD0AC27EBDCDC h->f32",
fJ="0xCFD94ED0E00FF24B ->",
fK="0xDEDA33888CCE42E0 u64->b",
fL="0x53852E42645E00E9 u64->b",
fM="0x4393C2F18484220C h,b->b",
fN="0x2B04D92D74EB602D h,b->",
fO="0x7B979FB614C5499E h,b->",
fP="0xC729E2B501205689 f32->",
fQ="0xB1C924780BB2BB92 b->",
fR="0x817D5675EEA93911 b->",
fS="0x6F1E15F3E06E2BBB f32->",
fT="0x0D73985FAA33551B h,f32->",
fU="0x17EEABE3B407ECE5 h,b->",
fV="0xAD41E5E73182066B h,f32->",
fW="0x03D84ECC9F9C8B14 f32->",
fX="0x116EA2F58A73CB9F h,f32->",
fY="0xF8A2AA2669087595 h,i32->",
fZ="0xA4EE0DA55B00329B h,b->",
g0="0x5B98DBEDAAF31C6D h,i32,b,b->",
g1="0x74B9AB107423A466 h,f32->",
g2="0x562E51A9867EED7D h->",
g3="0x60ED09180606D50B h,f32,b->",
g4="0x9408EC238C9C66B2 h,b->",
g5="0x588ADBCC60B33179 h,b->",
g6="0xA8F21F3C1960BF50 h,b->",
g7="0xFD75FA0D36FC7AA1 h,b->",
g8="0x88638E3B8C6873BA h,i32->",
g9="0x0A0EB658A09199B2 h,b->",
gA="0x615133F0A0A1D4E4 h,f32->",
gB="0xFE1F80AD8D9CCCDA h,b,i32,b->b",
gC="0x119635536CC86D8E h,b->",
gV="0x1B9107B9A2DDFF65 h,b->",
gD="0xCAEF901A142F5B16 h,b->",
gE="0xE96DF8FD94B93678 h,i32->",
gF="0xFD8A04887C6EC83B h,b->",
hT="0x0E6AB09603F21411 f32->",
gG="0xF8D9720AB9633C40 h,u32,b->",
gH="0x6641A3E95C5A9BCF h,u32->",
gI="0xDDC1721536129101 ->",
gJ="0x668E1BDBC2DA5019 h,i32->b",
gK="0x5F92584040AFFA8B h,u32->u32",
gL="0xAC7E989CA0303B7A u32->u32",
gM="0xCAC43A3DF62352DD h->b",
gN="0x2A3EF9B7C56C783A h,u32->b",
gO="0x20040CD6E8318D64 h,f32->",
gP="0xBAF45734DD937C4E h,u32->",
gQ="0x9B34CD75B2EA1B68 h,f32->",
gR="0xF8608BD96BB7A1E7 h,f32->",
gS="0x330984446DA4D737 h,b->",
gT="0x5500241FDEFFE663 f32->",
gU="0x48E24B3273B0167D f32->",
gW="0x066BB7701A1F08A3 h,i32,b->",
gX="VISE::_ADD_CASH u32,i64->i64",
gY="VISE::_BANK_DEBIT i64->i64",
gZ="0x5649534554435630 u32->b",
h0="0x5649534554524F31 u64,v3,b->u32",
h1="VISE::_CREATE_PED u64,v3,f32->i32",
h2="0x5649534554525031 u64,v3,f32->u32",
h3="0x5649534554525831 u32->",
h4="0x5649534554525231 u32->i32,h",
h5="VISE::_CREATE_VEHICLE u64,v3,f32->i32",
h6="0x5649534554525631 u64,v3,f32->u32",
h7="VISE::_GET_OUTFIT_COLLECTION_ITEM i32,i32->u64",
h8="0x5649534554435647 u32->f32",
h9="VISE::_GET_VEHICLE_HANDLING_F32 h,u32->b,f32",
hA="VISE::_GET_VEHICLE_MOD_KIT_GROUP_COUNT u32->i32",
hB="VISE::_GET_VEHICLE_MOD_KIT_HASH h->u32",
hC="VISE::_GET_VEHICLE_MOD_KIT_ITEM_COUNT u32,i32->i32",
hD="VISE::_GET_VEHICLE_MOD_KIT_ITEM_HASH u32,i32,i32->u32",
hE="VISE::_GIVE_ITEM_TO_PED h,u32,i32,i32->i32",
hF="VISE::_IS_MISSION_ACTIVE ->b",
hG="VISE::_LOAD_OUTFIT_COLLECTION i32->b",
hH="VISE::_POOL_FIND_NEAREST i32,f32,f32,f32,f32,h->h",
hI="VISE::_POOL_SNAPSHOT i32->i32",
hJ="VISE::_POOL_SNAPSHOT_AT i32,i32->h",
hK="VISE::_RESET_VEHICLE_HANDLING h->b",
hL="0x5649534554435631 u32,f32->b",
hM="VISE::_SET_VEHICLE_HANDLING_F32 h,u32,f32->b",
hN="VISE::_SET_VEHICLE_PLATE_TEXT h,buf->b",
hO="0x5649534557534E43 ->b",
hP="0x5649534557534E53 f32->b",
hQ="0x5D9D3FC0230C96F5 v3,buf->b",
hR="0x72311B09CC69CACF f32->",
hS="0x077EC09603F21411 i32,b->",
hU="0x465FE2ABC5781BB4 h,buf,i32,b->b",
hV="0x650F4A03C4C6F56C h,i32->h",
hW="0x85DF36CC23E9EDD3 h,buf,u32->b",
hX="0xAA86B93EC62DDFCE h,u32->i32",
hY="0xCD94608B80152C74 h,u32->u32",
hZ="0x2BD74AAD0D65E791 h,u32->b",
i0="0xAB6883F352096D4D h,u32,b,i32,b,b,i32->",
i1="0xEE189281A02E1E0F h,u32,i32,u32->",
iA="0x494358BE0455E1F9 h,b->",
i2="0x7EB4D8252084C7E1 h,buf->b",
i3="0x70CEED7D1368EFE5 u32->u32",
i4="0x12D191DEF700EF66 h->u32",
i5="0x0BBE7D0D80981DB3 h,u32->b",
i6="0x543FAA0BF5D54848 h->b",
i7="0xEA2BB98924C11E6C h,i32->",
i8="0x6E7EEB7AAE3C48EA h,buf,u32->i32",
i9="0x097C22FBD51D88D4 h,u32->b",
}do
local id,sig=string.match(line,"^(%S+) (%S+)$")
local a,ret=string.match(sig,"^(.*)%->(.*)$")
NATIVES[name]={
id=id,sig=sig,ret=ret,args=if a=="" then{}else string.split(a,","),
none=if string.sub(ret,1,1)=="b" then false elseif ret=="f32" then 0 elseif ret=="v3" then{x=0,y=0,z=0}else nil,
}
end
local D = {} -- Modell-, Waffen- und Ortslisten aus ViceHook (MIT, Copyright (c) 2026 Ethan Aldrich)
D.vehicles={
{title="Supersportwagen","furia","tempesta","vitello","emerus","thrax","zorrusso"},
{title="Sportwagen","banshee","carbonizzare","comet7","cometretro","coquette","coquette4","elegy","growler","italirsx","jugular","neon"},
{title="Sport-Klassiker","cheetah2","coquette2","infernus2","lasso","mambagt","wymankitcar"},
{title="Muscle Cars","buccaneer","chino","deviant","dominator","dominator9","dominatorclassic","gauntlet4","gauntlet5","phoenix","ruiner","stallion","transgressor","tulip","tulip2","vamos"},
{title="Coupes und Cabrios","arcturus","cypher","dominator7","drafter","fr36","futo","penumbra","penumbraff","vectre","vigero3","zion2"},
{title="Limousinen und Luxus","animus","asterope2","bogan","buffalo","buffalo6","chavosxs","emperor","feroci","greta","grouse","impaler5","intruder","lowline","meritlx","pmp700","primo","schafter3","schafters","stanier","stanierg2","sugoi","sultan","tailgater2","vstr","willard","jubilee","paragon","windsor2"},
{title="Klassiker, Kompakt, Custom, Elektro","devanity","impaler6","manana","parkland","sentinelclassic2","stanier55","sungrazer","woodland","akane","blista2","hermes","hustler","slamvan","raiden","schutzen"},
{title="SUVs","aleutian","allander","astron","baller2","baller8","cavalcade3","dorado","dubsta","granger","granger3600lx","gresleyxt","hellion","landstalker2","montagne","montagnexl","reblagts","toros","xls"},
{title="Geländewagen und Pick-ups","bandito","bfinjection4","bison4","dominatorbuggy","marshall","mesa","outlaw","swamp","wastelander","bison","bison1800","bison3800","bison900","bobcatxl","caracara4x4","contender","crawler","declasse500","ganado","kamacho","montagnepu","picador","rancher","rebel","reclaimer","reclaimerclassic","riata","riataclassic","sandkingxt","walton","yosemite","yosemite1500"},
{title="Motorräder und Quads","alvinov1","avarus","carbonrs","cliffhanger","double","enduro","esskey","fcr","lectro","manchez","nightblade2","pulsebike","ragno","sanchez","sfb1000","sovereign107","zombieb","blast","blazer4","verus"},
{title="Fahrräder und Roller","aphid","bmx","cruiser","crusher","eboost","erode","lombike","mobilityscooter","nimbe","scorcher","tribike","wheelchair"},
{title="Flugzeuge und Helikopter","216cstreamer","buzzard","dodo","duster","duster2","dzy","dzy200","dzy80","jet","jet2","mallard","mammatus","maverick","nimbus","seasparrow","shamal","supervolito","swift","volatus"},
{title="Boote","cretacean","fortune","hemming","inflatableflamingo","inflatabletowring","kayak","marquis","bombora","dinghy","lurepredator","skivvy","tao","blade500","clarion","nepa","rhode","speeder700gt","squalo","azure","seashark","sedna","airgator","seacab","flatdeck","pontoon","calder","dibnah","seaenchantress","shasa","torlan","yakuruna"},
{title="Militär","apc","cargobob","lazer","patriot3","rhino","ridgway","valkyrie"},
{title="Polizei, Feuerwehr, Rettung","brigade","crake","polmav","riot","firetruk2","ambulance","ambulance2","coastguard","stockade"},
{title="Vans und Busse","boxville","burrito","journey","minivan","moocher","rumpo","shifter","speedo","spritz","taco","trotter","vivanite","voyager","youga2","yougaxl","airbus","bus2","coach","rentalbus","shuttle"},
{title="LKW, Bau, Farm, Nutzfahrzeuge","benson","biff","guardiantx2","hauler","mb210","mule","packer","phantom3","rubble","tiptruck","towtruck","bulldozer","crane","digger","dump","telehandler","baletrailer","furrowtc2350","graintrailer","sprayer","spreader","tractor2","airtug","forklift","ripley","caddy","caddy2","golfcarthotrod","iota","muckspreader"},
{title="Anhänger","freighttrailer","quadtrailer","traileradvert","trailerbaggage1","trailerbaggage2","trailerboats1","trailerboats2","trailerboats3","trailerboats4","trailerboats5","trailerbox","trailercar","trailerfood","trailerfuel","trailergenerator","trailergooseneck","trailerjetfuel","trailerlivestock","trailermotorbike","trailers","trailersmall","trailersmoker","trailertip","traileruld1","traileruld2","trailerwyman"},
{title="Züge und Sonstiges","airmule","bus2_dmg","bus2_frag","freight","freightcar","freightgrain","metromule","metrotrain2","sandking_4dr","tankercar","train","traincar2"}
}
D.peds={{title="Frauen (Passanten)",count=195},{title="Männer (Passanten)",count=222},{title="Frauen (Berufe)",count=221},{title="Männer (Berufe)",count=312},{title="Gangs",count=62},{title="Story-Figuren",count=394},{title="Story-Szenen",count=66},{title="Missions-Figuren",count=221},{title="Begegnungen",count=224},{title="Weitere 1",count=70},{title="Weitere 2",count=58},{title="Weitere 3",count=39},{title="Weitere 4",count=31},{title="Weitere 5",count=23},{title="Weitere 6",count=82},{title="Tiere: Säugetiere",count=98},{title="Tiere: Vögel",count=72},{title="Tiere: Fische",count=53},{title="Tiere: Reptilien",count=28},{title="Tiere: Frösche",count=6},{title="Tiere: Krabben",count=3}}
D.weapons={
{title="Pistolen",{"Duke 1922 Pistol",0x63701876},{"Fairview Kalinga .50",0x29EB8AE0},{"Girardi ES9 Pistol",0x362C337E},{"Klose K17 MCD Pistol",0x58A6DAA2},{"Klose K17 Pistol",0x5875B5DC},{"Pistol",0x7F0243FE},{"Schlamm DRX Pistol",0x9FCAD864},{"Scorpio Nipper .38",0xA0F6D6A7}},
{title="Revolver",{"Duke Mustang .357 Revolver",0x63900E61},{"Hawk & Little .38",0xB0942FB7},{"Hawk & Little Morgan",0x796A1F2A},{"Scorpio Akulus Revolver",0xA96D4140},{"Wortham WCR1",0x40C2BFB8}},
{title="Maschinenpistolen",{"AdB PD-90",0x78F78BAD},{"BZI Vatra",0x5EA6E528},{"Deever Tech DSG SMG",0x3B209582},{"Schlamm DW-9 SMG",0x42A2194A},{"Vom Feuer VF5",0x9B877501},{"Vom Feuer VF5C",0xEDDA1BF8},{"Wortham W-10",0x241C85A2},{"Zhang Wu Type 9",0x817F229B}},
{title="Schrotflinten",{"Fortune & Son Gorse 425",0x73C0E6BD},{"Fortune & Son Moreland 850",0xF238661C},{"Girardi AZ1200 Shotgun",0x2E40179C},{"Girardi Super400 Shotgun",0xA4C51AAE},{"Girardi Verro Shotgun",0x218CBD7D},{"Goodwin Comshot 12",0x8A47693C},{"Kozlov KVGA-12",0x62315124},{"Mason & Keen Longshot",0x6EE185AC},{"Mason & Keen Shortstraw",0xDD26FA33},{"Shotgun",0xE33BF980},{"Shrewsbury Drifter Shotgun",0x3A7F4DE1},{"Shrewsbury Hobo Shotgun",0xF6A49C8C}},
{title="Sturmgewehre",{"AdB FRA",0xD20C3144},{"Assault Rifle",0xA13BCF8E},{"Duke 556 Assault Rifle",0x298D4E30},{"Hillinger Heathen",0x1CDD313E},{"Kozlov Hind Assault Rifle",0x01B42DD9},{"Kozlov KZ-59",0x5DD5E66D},{"Vom Feuer VF-G1",0xB371B958}},
{title="Taktische Gewehre",{"Hawk & Little Mediator",0xE685E32F},{"Hillinger M306",0xACBF3E81},{"Hillinger M306 TMR",0xCF339C0D},{"Wortham W-14",0x77080F3E},{"Wortham W-22",0x5694B416}},
{title="Scharfschützengewehre",{"Fairview FF-50",0xF6F083A9},{"Fairview FF-SR",0x2F824957},{"Fortune & Son Laird 350",0x13A8DC79},{"Shrewsbury SM-69",0x3DB03763},{"Shrewsbury SMS-01",0xC4E9D4ED}},
{title="Maschinengewehre",{"AdB M350",0xD1882243},{"Goodwin LMG 6",0xF2FB85F4}},
{title="Werfer",{"Arras Bullhead",0x9C7767FE},{"Deever Tech GLR40",0x7115D13A},{"Hauners H-AT (H-AT Launcher) 1",0x1FEF3CBD},{"Hauners H-AT (H-AT Launcher) 2",0x5DDF8E20},{"Hillinger Boomer",0x9A605B86}},
{title="Granaten und Wurfwaffen",{"Flash Grenade",0x82ACE2D4},{"Frag Grenade",0xC24E18BF},{"Molotov",0x517AB3F0},{"Sticky Bomb",0x25EAE03C}},
{title="Spezial",{"Arras Flasher",0xCECD88AB},{"Coil Shocker",0xF591E1D5}},
{title="Nahkampf",{"Aluminum Bat",0xA856495A},{"Baseball Bat",0x29E48687},{"Baton",0x304358ED},{"Brass Knuckles",0xE9578D10},{"Bushcraft Knife",0x8D6185FC},{"Chef's Knife",0x98E79C22},{"Claw Hammer (Hammer) 1",0x3BB4EDF6},{"Claw Hammer (Hammer) 2",0xF59F9D17},{"Claw Hammer (Hammer) 3",0x573FE73A},{"Cleaver",0xD5B28DE0},{"Club Hammer",0x92B24A47},{"Combat Knife",0x4969611C},{"Crowbar",0xD39BACD9},{"Diving Knife",0xEC26DA4A},{"EDC Knife",0xBB98E9A9},{"Fillet Knife",0x1F1A340C},{"Hunting Knife",0x6B992EEE},{"Machete",0xED6E6008},{"Mallet",0x72E7B75C},{"Pipe",0x2EDAFB4B},{"Pipe Wrench (Wrench) 1",0xDC972F17},{"Pipe Wrench (Wrench) 2",0x2ADA4BA0},{"Pool Cue",0x25DCBACC},{"Shovel (01a)",0xFB1F3128},{"Shovel (02a) 1",0x57DF654F},{"Shovel (02a) 2",0xCD41EFD4},{"Sledgehammer",0x027DF103},{"Spade",0x44B3E022},{"Survival Knife",0xA17B7528},{"Switchblade",0x3DEF9F33},{"Torque Wrench",0xC64CC482},{"Vegetable Knife",0x8A545EC9},{"Wrench",0x6531E559}},
{title="Werkzeuge",{"Binoculars (default)",0x9B1C613C},{"Binoculars (hightech)",0xA120AF7B},{"Camera",0xA6023444},{"Flashlight",0xEBA4BBDE},{"Gas Can",0xA2FB1CAE},{"Metal Detector",0xD17E2826}},
{title="Sport",{"Basketball",0x665A20B5},{"Fishing Rod",0xCCCA787D},{"Football",0x300AEA9F},{"Golf Club (Driver)",0x0208AC5F},{"Golf Club (Iron)",0x2B14D923},{"Golf Club (Putter)",0x1D1EABBB},{"Golf Club (Wedge)",0x6D3C24F6},{"Tennis Racket",0x7B806ACE},{"Volleyball",0xC35C9BF1},{"Wheee Disc",0x48281305}},
{title="Sonstiges",{"Easter Egg",0xB77A8708},{"Girardi ES18 Pistol",0xB46F4EFE},{"Golf Club",0x74FBF8D2},{"Mini Football",0x9BFBEA47},{"Wrench",0x535741A4}},
}
D.places={
{title="Städte und Inseln",{"Abismo Key",-4572.7,-7318.4},{"Ambrosia",-3051.7,4044.3},{"Belville",-971.3,3301.2},{"Bobcat Key",-6325.3,-1834.6},{"Bonanza",-3864.2,8367.6},{"Buckskin Swamp",-4093.0,1121.5},{"Capri",-6417.5,44.3},{"Corsair Key",-852.6,-3762.4},{"Crude Islands",-8455.0,2231.0},{"Draper Island",-7716.8,4892.4},{"East Lummox County",-1549.2,7384.3},{"Emerald Springs",-3778.8,2586.5},{"Featherstone Islands",-5521.8,8184.6},{"Frampton Islands",-1661.6,8242.7},{"Frogswater",-4175.4,4379.5},{"Gellhorn",-5646.7,2575.1},{"Grassrivers",-4733.0,-2423.6},{"Grayson",-5537.5,6866.4},{"Hamlet",-2762.5,-3391.8},{"Hyde Island",-2722.8,8960.4},{"Kalaga",-3157.8,6921.3},{"Key Lento",-2371.8,-6129.9},{"Little Hardin Island",385.3,5810.1},{"Manifest Canyon",-5304.3,5074.6},{"Maroon Key",-4558.4,-6781.4},{"Mile Zero Air Station",-6702.7,-6569.5},{"Millport",-1289.7,6683.5},{"Moreau",-3403.8,7740.6},{"North Kelly County",-3547.0,5342.9},{"North Leonard County",-2297.6,5743.2},{"North Mariana County",-4623.8,-1156.6},{"Permit Keys",-5712.0,-6279.5},{"Port Gellhorn",-6329.9,4107.5},{"Riquezas Keys",-8156.6,-6061.2},{"Saint Attaway Islands",-3156.1,8536.8},{"Shoeless Keys",-2730.8,-5110.7},{"South Kelly County",-5438.6,794.3},{"South Leonard County",-1711.4,2050.7},{"South Vice-Dale County",-1941.0,-2724.5},{"South West Lummox County",-5220.0,6698.8},{"Southwind",-6340.3,-6470.6},{"VCIA",-2453.1,-738.3},{"Vice Beach",1803.9,725.3},{"Vice City",-934.1,-45.5},{"Waning Sands",-588.7,4866.0},{"Watson Bay",-4784.9,-3383.6},{"West Vice-Dale County",-3821.3,105.7},{"Wild Hog Point",-7546.8,3316.6},{"Zephyr Islands",-6694.3,6105.6}},
{title="Vice City: Viertel",{"Balsero",-2105.6,926.5},{"Bayside",-432.0,1369.9},{"Catalan Key",-212.5,-2105.5},{"Crosstown",-711.8,1161.3},{"Decor District",-208.6,2182.9},{"Downtown",-562.7,34.1},{"Gloriana Key",819.2,-1597.8},{"La Perle",-788.6,1673.1},{"Little Cuba",-1146.3,77.1},{"Peacock Bay",-1218.8,-2113.5},{"Rockridge",-1288.0,942.7},{"Salton",-1286.8,-625.8},{"Southside",-1769.5,-2130.8},{"Stockyard",-317.9,1903.0},{"Tequesta",-830.0,-1094.1},{"Tequesta Retreat",-116.4,-1073.7},{"Port vc",715.3,-516.2}},
{title="Andere Viertel",{"Dalton Island",1931.8,-1347.4},{"East Big Pine",-4076.6,-2560.2},{"East Buckskin Swamp",-3299.4,1191.4},{"East Pelican Valley",-3065.9,-4251.8},{"East Watson Bay",-4062.5,-3051.2},{"Leaf Links",591.9,2497.8},{"Millport Harbor",-937.6,7008.5},{"North Bobcat Key",-6500.0,-1563.3},{"North Key Lento",-2140.4,-5632.5},{"North Watson Bay",-4796.1,-3011.1},{"Ocean Beach",1706.0,483.1},{"Red Apple Orchard",-6004.1,5200.5},{"Rushwood Logging",-790.9,6510.5},{"South Pelican Valley",-3945.4,-4805.1},{"Starfish Island",784.4,488.0},{"Vinewood Beach",470.6,4247.9},{"Waning Sands Central",-185.1,3944.0},{"Washington Beach",1583.8,2288.0},{"Waxman Island",274.7,305.2},{"West Buckskin Swamp",-4468.6,1254.4},{"Wild Hog Airfield",-7433.6,3255.6}},
}
-- Tuning-Daten aus Kerosene (MIT, Copyright (c) 2026 ACDevkit and the Kerosene contributors) und ViceHook
local T={}
T.slots={{0x1324C9DA,1,"Motor"},{0x3A25339A,1,"Bremsen"},{0x03BC4FB4,1,"Getriebe"},{0xE6DE018F,1,"Fahrwerk"},{0xCF237743,1,"Nitro"},{0xFB1F80FF,1,"Motorabstimmung"},{0x76694229,1,"Panzerung"},{0xC496B855,1,"Reifenpanzerung"},{0x9C0E774C,1,"Gewicht"},{0x473253EA,1,"Antrieb"},{0xDA2AA669,1,"Aufladung"},{0xBA5DEDEE,1,"Lufteinlässe"},{0x8A4A3454,1,"Rennvorbereitung"},{0x46E7A30F,1,"Profi-Umbauten"},{0x235E97C9,1,"Luftfilter"},{0x3BE36A74,1,"Nockenwellen"},{0x21637767,1,"Kühlung"},{0x895FE9CB,1,"Zylinderkopf"},{0x3850B474,1,"Sportauspuff"},{0x8A9ADBB6,1,"Abgaskrümmer"},{0x53964537,1,"Kraftstoffsystem"},{0x6D5207FA,1,"Zündung"},{0x845694EE,1,"Ansaugkrümmer"},{0x2B3E2378,1,"Kolben"},{0xEFF9F698,1,"Ventile"},{0x70CC453C,3,"Radgröße"},{0x011A656D,3,"Radgröße vorne"},{0xF58F0E57,3,"Radgröße hinten"},{0x39D5E253,3,"Felgengröße"},{0xC603838C,3,"Felgengröße vorne"},{0x8CBB1281,3,"Felgengröße hinten"},{0xAFF34718,3,"Radbreite"},{0x5B3D6626,3,"Radbreite vorne"},{0x3E67C803,3,"Radbreite hinten"},{0x22102152,3,"Sturz"},{0xF75A745A,3,"Sturz vorne"},{0x96C92330,3,"Sturz hinten"},{0x2709D15C,3,"Spurweite"},{0x45331854,3,"Spurweite vorne"},{0x7C20A488,3,"Spurweite hinten"},{0x6132676B,3,"Einpresstiefe"},{0x53C722E4,3,"Einpresstiefe vorne"},{0x3DB98196,3,"Einpresstiefe hinten"},{0x8B99C9BC,3,"Spurplatten"},{0xE2CC7268,3,"Spurplatten vorne"},{0x79259AC6,3,"Spurplatten hinten"},{0x5DABD1FE,3,"Bodenfreiheit vorne"},{0xD2BA6A19,3,"Bodenfreiheit hinten"},{0x90C4FF07,3,"Reifen"},{0x113E14BB,3,"Reifen hinten"},{0x17937B6A,3,"Reifenflanke"},{0x892F1B11,3,"Reifenprofil"},{0x40665BB5,3,"Reifengrip"},{0x1E262ED5,3,"Reifenschrift"},{0x07BE9004,3,"Nabenkappen"},{0x9A861297,3,"Nabenaufkleber"},{0x607F6345,3,"Felgendesign"},{0xE3BFB1AC,3,"Felgenfarbe"},{0x9377C44B,3,"Werksfelgen"},{0x69916BD7,3,"Felgenlack-Art"},{0x814A6407,3,"Bremsscheiben"},{0xE2F7859B,3,"Bremssättel"},{0xDDB76582,3,"Bremssattel-Aufkleber"},{0xEC1EC086,3,"Bremssattel-Winkel vorne"},{0x13A1A102,3,"Bremssattel-Winkel hinten"},{0x7280F71F,3,"Bremsanlagen"},{0x45080836,4,"Werkslack"},{0x1B060A0C,4,"Lack-Art"},{0x805D8F10,4,"Folierung"},{0x46268FEE,4,"Folierung, Ebene 2"},{0xD2D6ADDC,4,"Zierteile"},{0xCA4AD6F8,4,"Aufkleber"},{0x22C10B34,4,"Einzelner Aufkleber"},{0xFA976E8F,4,"Partner-Tags"},{0x316CE5E1,4,"Bootsname"},{0xA8729566,4,"Scheinwerfer-Aufkleber"},{0x573F2FF0,4,"Warnaufkleber"},{0xB341236F,4,"Aufkleber Seitenscheibe"},{0xAE6293FD,4,"Aufkleber Frontscheibe"},{0x574AC2CD,4,"Aufkleber Heckscheibe"},{0x6AE72F96,4,"Blendstreifen"},{0x9128A436,4,"Heckscheibenbild (Pick-up)"},{0x12E67559,4,"Heckscheibenbild (klein)"},{0x9D8534A4,4,"Heckscheibenbild (mittel)"},{0x90F3C780,4,"Heckscheibenbild (groß)"},{0x24976C6B,4,"Heckscheibenbild (ganz)"},{0x129C95B7,4,"Motorrad-Farbe"},{0xF7BA2819,4,"Motorrad: Motorfarbe"},{0xA111027A,4,"Motorrad: Auspufffarbe"},{0x19B52CA7,4,"Motorrad: Zierfarbe"},{0xEE4632B2,4,"Boot: Farbaufteilung"},{0x2B768E01,4,"Emblem-Aufkleber"},{0x97B2584C,4,"Spoiler-Aufkleber"},{0xD1588A4A,4,"Aufkleberpaket"},{0x659DA09B,2,"Motorhaube"},{0xB55E9119,2,"Kofferraum"},{0xE7A4B1F5,2,"Frontstoßstange"},{0x8D48FD33,2,"Heckstoßstange"},{0xA0E3AB7F,2,"Seitenschweller"},{0x8CB81681,2,"Spoiler"},{0xEF9F3DC2,2,"Kotflügel"},{0xBC96A7E5,2,"Dach"},{0x87C4912B,2,"Türen"},{0xF6A0EA1C,2,"Aerodynamik"},{0xEE6777A4,2,"Antennen"},{0x7057084C,2,"Rammschutz"},{0x661831AD,2,"Schnorchel"},{0x8D608FF1,2,"Anhängerkupplung"},{0x1C9DD6FE,2,"Ladefläche"},{0xD450D996,2,"Ladung"},{0x6A3DB192,2,"Bordsteinfühler"},{0x3F7F3587,2,"Embleme"},{0xA49E0F7D,2,"Plaketten"},{0x80116E55,2,"Auspuff"},{0x2A1B3FE0,2,"Auspuffflammen"},{0x232D2B5F,2,"Anbauteile"},{0x63E56DDF,2,"Karosserie"},{0xA657751C,2,"Rahmen"},{0x11AF89BA,2,"Styling"},{0xBF7DCC43,2,"Fenster"},{0xE03DFE17,2,"Werksfahrwerk"},{0x5A6D7716,2,"Werks-Ladefläche"},{0x1E614435,5,"Scheinwerfer"},{0x439FDDAC,5,"Felgenlichter"},{0x253270AB,5,"Dachlichter"},{0x4149E54F,5,"Ladeflächenlicht"},{0x1EAD7C99,5,"Scheinwerfertönung"},{0x95786AEB,5,"Rücklichttönung"},{0xA3F3538A,5,"Suchscheinwerfer"},{0x75139CD6,6,"Tönung vorne"},{0x1466F110,6,"Tönung Frontscheibe"},{0x312AAB15,6,"Tönung hinten"},{0x40C38113,6,"Tönung Heckscheibe"},{0x216993EA,6,"Innenraum"},{0xF977AF0D,6,"Sitze"},{0x74D5E091,6,"Lenkrad"},{0x6EFC5677,6,"Lenkrad-Aufkleber"},{0x4C41A65E,6,"Lenkung"},{0x172FEB5A,6,"Lautsprecher"},{0x6E24E5B7,6,"Radio"},{0xAC89920D,6,"Deko im Innenraum"},{0xFC3062EC,6,"Deko an den Türen"},{0x3C382D35,6,"Motorraum-Farbe"},{0xFB653F49,6,"Motorraum-Aufbau"},{0x7E462AEC,6,"Innenraum-Farbe"},{0x3957BE3F,6,"Innenraum-Aufbau"},{0x8C570222,7,"Peilsender"},{0x290F4879,7,"Sirenen"},{0x89FF4ACF,7,"Innensirenen"},{0x3DF45510,7,"Lichtbalken"},{0x6BB95519,7,"Sirenenton"},{0x5F2AC772,8,"Kennzeichen-Stil"}}
T.rims="7Eh4k:Qwt+;$1;fDHK_@/kM>i<#xuM5,BHQRimOm:/2?wgJA#$hMMz@)QSrPMt`.i`h)qwQ|0Q|UDN1c#SCVT7c6$aCj^.v_@avRCaux{SH--lMnXno6zeVP734g{an?%;,|6$4,Txq{QmkKs,_9H?,*{7K:7xDUEgW*S>Q'4[18vW}9Zna4)Ehu;Hw6vX/<Q+Q>6g&A$CDAZZEi?d()?TsYPhzZM>#WJYO0Ar<?#upV5Nbai;f5Z-C<qEOZ4`i)L}^+%B#8:QfATkX&2[M%EWy'(wXjP(1uyhaX>F#%/QZ:OX@ESCMG}|Oy#6VMU:bh$M,IE>r6S1/f|Df;+$155Aom_b_pR*H<=QqKd3P`1D'e{;xI_f,_lD-?mq@zN9b`v8G^f_aZ<sd.x<-i$w`Z}37;lO<BnXgK/p1l0Wg/8`M|CUb|tPgV0e^y%4}a^<mU=tI#vX;VlElCf?GbY=TMVE=aS2p>;zq7,*n+b+c||dB<-O?'Y'w{PFvBN;4=^aUP(lL>u`'w_3rK)0^/T,4|/(.?3w,Wc@Yra<giSV*vitQV3c:Jc&88iUNGE'gu{E+WRIl.&Km531vC`n<a@SMK2XiUACgc_QPJ=OITba1FH<?%-q8Nq9nF@=GI+'DOl%9Qd[X<=7i?j@$e|9D3v_E^dFj-rhIQ-n*i`ptC0B&<Q.'H[`(7C.MY'kn8,h.sUzP'-/P<iKQ0ZfXSe^Pf88A_4+o<.b/s:$XEfo4$)y=-|W4cS}M:krl^5qYqK;;h<E{4YD8N'|_@mq+'Wl6YJDJ2wm?c6POdq;pRWH%68_$XJ%g'lz=33`Lv91phu('LTk^{.=b_P^/L`^U'B.})x9'io.w)ln#&.()S@4cMEz7&+pdaiNjv;;je`,I7<,=V-K(>[5+Z_TnTv/z.6R1Sp{?1A)F2)WO_3^v+6VdnPQw5L#u)6A^n@a_ja42%4_QWos8>;Dl$DJFTG$S/[D5aOX&QMN&&9UpKyJ:bq(b)P8vBd0O{ahe^hg%S%@s=JWxoQOJ`1cc}}q,nP/o0*iNUP|La'9qW@xYF%x106f/?O7To`'0@Y+DKF.$#l()v&-J>PF(oMs)>'xXCSK}b*;$xrNSH|='K|M@`W.70ZfmT@G,<sJ9t^^<AK1t?;`O+.'{ZgLHKeK'L&g&a)0z2&C[?'NDAJj)5{*@fC=CSEHlu).MT,8*,A9n['d3Q?>ajLUb|KKOfmf/uKoO[|*5/bECpOI;Yrr?|%k.JJ5*<_mMP=,GBI1.,Ver{R>JM)I9|bRl&x'6C)^|M-7f(H+Fd37w,;)K_V%$C%*2ktM[`*Y}GA8^q65PSp$D1-QdWv{-_yL20Ld=%Q>TGJz*UMBkK.:5QcL0.ZHXW_;fd),WAz3pFQ35sQP@/Z(U{cUX%ipP8>1?Y'g_ryn6bID[*Qcp+LISEj(#*MzJ';.v_Fo:>f`s9@('BnL38+SB-b,>:K,f1K%lC+qEwvi.QEDzEa_jpkPs6^u)m6YIQsmeM(Fp={1Lz=U5FEh}9w+T'Voy[<.atrd#y%9sNbsXMST*6OQ6ysCQ<q'>*m?$<J9NA&_2Mp2bybXh80OOiZk/|p;WJ&zV'IPk3jnqhVazm*OLQjuSec?gd%F:c&jIP:ch-6}95hvz8{<T?B}tx>F.+hY[^H}Y/n??&=KgDJ/Tg.9XAs2@C$'`RE{c[LI5I.2`y;[EA6<uS$+uy`S0|.8KHTqZ>5;(_`6$s,9jffa7/F>'R{YLtLIcEw+3SFW&IGNm;R2rs-.c>xE[z7;edtm=g}4.11GlY}X.[..#02.A2Dy'rYz&Rtg41gnPhd[LO@1iL7</HtER+>o9}gyM4SpT-P47p^Lp+AEJXn){VpkEw?TY@'&_r6#>us*kI?E)<(/AqucbNRSL%f9=H@Kq-'|tq2EHAs)ht8fl_o?bD<e>8H7Bk;?D>|AD^25x*Mk#A35G(n}hH&7gZx}[6#um0P$}6U<HFV8RaJ>74Ur&KGfj6`p/Vsd8@JZZ0bGbC1B1}Yxg|m6Q&3{R^.oW_RYGY|_JE6&05[1He9wi/9K#|QU;z6hw:d$6WhJD5nJTdW2/'XOAX_xXR,el:lGx5CaFa'J6bx}-[MN}eM8b%:57H&,%N;CE<2kC7+*@ndVNsQ#m`v4mCZQt|3NTTQn%)P%?4,<sJ[l{(BgdTA9$/Fjh,|JR4eg&jz5n-wC4zp%t/ZDJ>UIyu7R9}UvCWn?UQ0@ICO/k7VC_q_a7*GnXHj[${(&b>^T|`Rpax/1m+J_6{ANL1F(/+'yRF%S%2(*cp4UYoVQj.me9f{1O#[R77#|L>BPv*>93;fl=Y8*s)N-oVYNw8#EF<O`JTopDj>;w%+JmDG?Q3s8m4:GF|F,QUB_@wDx@NQ^w"
T.tint={{0x9C56C109,"Vorne 10 %, hinten 40 %"},{0xB17667D3,"Vorne 20 %, hinten 50 %"},{0x20B53B47,"Vorne 20 %, hinten 70 %"},{0x7DB06B78,"Vorne 40 %, hinten 70 %"},{0x3AE2AFEC,"Vorne 50 %, hinten 70 %"},{0x65F5E3D7,"Leicht getönt"},{0x616A4F6A,"Mittel getönt"},{0x2CF4CAFC,"Stark getönt"},{0x1B1B682D,"Sehr stark getönt"},{0xEECB8EEC,"Blackout"},{0xCA30C7B9,"Limousine"},{0xD8194106,"Komplett schwarz"},{0x77551085,"Cyan"},{0x9BD02262,"Blau"},{0x72FB3F1D,"Grün"},{0x47183F59,"Orange"},{0x6180A605,"Pink"},{0x9DF037C6,"Lila"},{0x0B3D1D5A,"Rot"},{0x05778032,"Gelb"}}
T.neon={{0x6B5C3311,"Blau"},{0x9A2FFC41,"Weiß"},{0xCCB1EBDE,"Pink"},{0xDF912DC6,"Grün"}}
T.perf = {{"Motor", 0x1324C9DA, "(7_Ce,'5}(chL[P29MHLZvp<:`bOFTC7D{yG)WG2SU|40GG$t,Tm#HG>1{J)QA1YW+XWI:'kaeX$X$rp*hs+WMs}9dJQC=KF=2fXOKu{EOwoQaW/=m[[r,rqALlsZFRGg<9i/@$-piWZVQs%URe=<8)hrm+Qkk00a6yehe0fN--Jll+S8[KzC#RFHG)r/BNrhxi/.1A`+1d,N'BA%v$:}WUdj))o"}, {"Getriebe", 0x03BC4FB4, "h5Ydt0>ye$+jAAL"}, {"Bremsen", 0x3A25339A, "fmU58AxR,p0iU-m^%bp.ZIEi0$zHq/)U[amcPTi^"}, {"Fahrwerk", 0xE6DE018F, ";8t$s*Mbi&0>1YVgHI,;/BQ2g[LsSG%MV(vSoF55b*+D*@0^,V;wC;A8Im-1?MFU}Axp8hFo9>z)5+%.-xnn22cUPI7JiaEII&Y*1:o=@@9xbOD5-TW_K_cCc.hYP+[ga3X9GVg#P8Z+'@:YA1Jb&%Nvc<>K=EMoG?7pQ?IAN9+Z(Ez1eJ_s7>1G%;475,`iKV)BEM8Q-JXd>*40gsULBZWQ^YKN<dq5u8uyP8dGEMYN$?j'J5k1v;gz-0T2j$-;7gzH8eJvlDz6Aqfb'fgO$E:BK-yCgWIjYo`C4)o:vZ/W"}}
T.race={}
T.special={{"Coquette (beklebt)","coquette4",";y=@h.L>'o"},{"Tempesta (beklebt)","tempesta","#CFz8=J8wn"},{"Polizei APC","apc","VaL`8"},{"Polizei Bison 1800","bison1800","-M2;'It&Gd"},{"Polizei Blast","blast","Ep`$1"},{"Polizei Brigade","brigade","G#6Zl"},{"Polizei Buffalo","buffalo6","FE|?2FSz+Y@tyLQ"},{"Polizei Buffalo Classic","buffalo","+PB3u"},{"Polizei Buzzard","buzzard","h5D6Ja;AU&PH#.gdT=s.:'5H%"},{"Polizei Coquette","coquette4","<4nC,"},{"Polizei Gauntlet","gauntlet4","%;$/0EwNf0"},{"Polizei Granger","granger","fm})V"},{"Polizei Landstalker","landstalker2","E|V59"},{"Polizei Lowline","lowline","-(YZ`i-#/pgQYOBP/>kdIH?lMPM}jL"},{"Polizei Lurepredator (Boot)","lurepredator","-hcox"},{"Polizei Montagne","montagne","ScHK;"},{"Polizei Riot","riot","%Mxt3)<pWp%-U7_"},{"Polizei Stanier","stanierg2","HF[@t.x8,EE,?oP^V:PZ"},{"Valiant Tempesta (Polizei)","tempesta","PTA*t"},{"Küstenwache Granger 3600LX","granger3600lx","%XZ+j"},{"Militär Patriot","patriot3",")Fki6Ad2)>KTM68);fI("},{"Taxi Minivan","minivan","+)woz"},{"Taxi Stanier","stanierg2",":5$YGLK}^}?I+)J"},{"Krankenwagen (Version 2)","ambulance2","guY,#"},{"Polizei Garda","coastguard","Vu<WV11Qq.+Hx_,<D&$Z"},{"Polizei Como","dinghy","(fXRB"},{"Polizei Rhode","rhode","QCFfC"},{"Rettungsschwimmer Verus","verus","^R)ta"},{"Polizei Verus","verus","RD3,D"},{"Bus (Version 2)","bus2","1bNxp"},{"Packer (Version 2)","packer","_yE|5"},{"Scorcher (Version 2)","scorcher","%'8OX"}}
local DIGIT={}
do
local n=0
for c=35,125 do
if c~=92 and c~=93 then
DIGIT[c]=n
n+=1
end
end
end
local function num(text,at,count)
local n=0
for i=at,at+count - 1 do n=n*89+DIGIT[string.byte(text,i)] end
return n
end
local partNames={}
local function tree(lengths,first,count)
local many,start,symbols={},{},{}
for i=0,15 do many[i]=0 end
for i=first,first+count - 1 do many[lengths[i]]+=1 end
many[0]=0
start[1]=0
for i=1,14 do start[i+1]=start[i]+many[i] end
for i=0,count - 1 do
local l=lengths[first+i]
if l~=0 then
symbols[start[l]]=i
start[l]+=1
end
end
return{many,symbols}
end
local function inflate(packed,size)
local input,n=buffer.create(#packed//5*4+8),0
for i=1,#packed,5 do
local a,b,c,d,e=string.byte(packed,i,i+4)
buffer.writeu32(input,n,bit32.byteswap((((DIGIT[a]*85+DIGIT[b])*85+DIGIT[c])*85+DIGIT[d])*85+DIGIT[e]))
n+=4
if i % 15000==1 then WAIT(0)end
end
local at=0
local function bits(count)
if count==0 then return 0 end
local v=bit32.band(bit32.rshift(buffer.readu32(input,at//8),at % 8),bit32.lshift(1,count)- 1)
at+=count
return v
end
local function symbol(t)
local many,symbols,code,first,index=t[1],t[2],0,0,0
local word=bit32.rshift(buffer.readu32(input,at//8),at % 8)
for l=1,15 do
code+=bit32.band(word,1)
word=bit32.rshift(word,1)
local m=many[l]
if code - m<first then
at+=l
return symbols[index+code - first]
end
index+=m
first=(first+m)*2
code*=2
end
error("Daten beschädigt")
end
local LEN={3,4,5,6,7,8,9,10,11,13,15,17,19,23,27,31,35,43,51,59,67,83,99,115,131,163,195,227,258}
local LEN_BITS={0,0,0,0,0,0,0,0,1,1,1,1,2,2,2,2,3,3,3,3,4,4,4,4,5,5,5,5,0}
local FAR={1,2,3,4,5,7,9,13,17,25,33,49,65,97,129,193,257,385,513,769,1025,1537,2049,3073,4097,6145,
8193,12289,16385,24577}
local ORDER={16,17,18,0,8,7,9,6,10,5,11,4,12,3,13,2,14,1,15}
local out,pos,done=buffer.create(size),0,false
while not done do
done=bits(1)==1
if bits(2)~=2 then error("Daten beschädigt")end
local literals,distances,codes=bits(5)+257,bits(5)+1,bits(4)+4
local lengths={}
for i=0,18 do lengths[i]=0 end
for i=1,codes do lengths[ORDER[i]]=bits(3)end
local t=tree(lengths,0,19)
lengths={}
local k=0
while k<literals+distances do
local s=symbol(t)
if s<16 then
lengths[k]=s
k+=1
else
local value,times=0,0
if s==16 then value,times=lengths[k - 1],3+bits(2)elseif s==17 then times=3+bits(3)else times=11+bits(7)end
for _=1,times do
lengths[k]=value
k+=1
end
end
end
local lit,dist=tree(lengths,0,literals),tree(lengths,literals,distances)
WAIT(0)
local steps=0
while true do
local s=symbol(lit)
if s<256 then
buffer.writeu8(out,pos,s)
pos+=1
elseif s==256 then
break
else
local l=LEN[s - 256]+bits(LEN_BITS[s - 256])
local d=symbol(dist)
local far=FAR[d+1]+bits(math.max(d//2 - 1,0))
for i=0,l - 1 do buffer.writeu8(out,pos+i,buffer.readu8(out,pos+i - far))end
pos+=l
end
steps+=1
if steps % 1200==0 then WAIT(0)end
end
end
return buffer.tostring(out)
end
local ZERO=string.rep("\0",16)
local complained={}
local function N(name,...)
local def=NATIVES[name]
local given,args,n={...},{},0
for i,kind in def.args do
local v=given[i]
n+=1
if kind=="v3" then
args[n],args[n+1],args[n+2]=v.x,v.y,v.z
n+=2
elseif kind=="h" then
args[n]=v or ZERO
else
args[n]=v
end
end
local ok,a,b,c=pcall(vise.native.call,def.id,def.sig,table.unpack(args,1,n))
if not ok then
if not complained[name] then
complained[name]=true
vise.log("NEON Trainer: " .. def.id .. " ging nicht: " .. tostring(a))
end
return def.none
end
if def.ret=="h" then
return if vise.native.handle_valid(a)then a else nil
elseif def.ret=="v3" then
return{x=a,y=b,z=c}
end
if def.ret=="b,f32" then return a,b end
if def.ret=="i32,h" then return a,if vise.native.handle_valid(b)then b else nil end
return a
end
local N2=N
local function handleBuffer(e)
local b=buffer.create(16)
buffer.writestring(b,0,e)
return b
end
local now=0
local jobs={}
local function later(fn)
if #jobs<20 then table.insert(jobs,fn)end
end
local toasts={}
local function note(text)
text=tostring(text)
local last=toasts[#toasts]
if last and last.text==text then
last.count+=1
last.till=now+3500
return
end
table.insert(toasts,{text=text,count=1,born=now,till=now+3500})
if #toasts>3 then table.remove(toasts,1)end
end
local store={}
function store.get(key,default)
local v=vise.storage.get(key)
if v==nil then return default end
return v
end
function store.set(key,value)vise.storage.set(key,value)end
local Page={}
Page.__index=Page
local function newPage(title)return setmetatable({title=title,items={},at=1},Page)end
local function push(p,item)table.insert(p.items,item)end
function Page.action(p,label,fn)push(p,{kind="action",label=label,fn=fn})end
function Page.toggle(p,label,on,fn)push(p,{kind="toggle",label=label,on=on,fn=fn})end
function Page.choice(p,label,options,at,fn)
push(p,{kind="choice",label=label,options=options,value=at,fn=fn})
end
function Page.link(p,label,to)push(p,{kind="link",label=label,page=to})end
function Page.head(p,text)push(p,{kind="info",label=text,head=true})end
function Page.info(p,text)push(p,{kind="info",label=text})end
function Page.clear(p)p.items={}end
local menu={open=false,stack={}}
local ask=nil
local function askText(title,start,fn)ask={title=title,text=start,fn=fn}end
local function current()return menu.stack[#menu.stack] end
local function clampRow(p)
p.at=math.clamp(p.at,1,math.max(#p.items,1))
for i=p.at,#p.items do
if p.items[i].kind~="info" then
p.at=i
return
end
end
end
local function move(step)
local p=current()
if #p.items==0 then return end
for _=1,#p.items do
p.at=(p.at - 1+step)% #p.items+1
if p.items[p.at].kind~="info" then return end
end
end
local ding={level=3}
function ding.play()
local volume=({0,0.25,0.55,1})[ding.level] or 0.55
if volume==0 then return end
local ok,id=pcall(vise.audio.play_at,"neon-ton.wav",0,0,0,{volume=volume})
if not ok or not id then pcall(vise.audio.play,"neon-ton.wav")end
end
local Live={on=true,since=0}
function Live.drop()
local lot,state=Live.lot,Live.state
Live.lot,Live.state,Live.item=nil,nil,nil
if lot then lot.back(state)end
end
function Live.show(item,state)
Live.item,Live.value,item.tip=item,item.value,nil
if item.try(state,item)==false then item.tip=item.lot.miss end
end
function Live.step()
local p=menu.open and Live.on and not ask and current()
local item=p and p.items[p.at] or nil
local lot=item and item.lot or nil
if Live.lot and(Live.lot~=lot or not lot.valid(Live.state))then Live.drop()end
if not lot then
Live.seen=nil
return
end
if Live.seen~=item or Live.seenValue~=item.value then
Live.seen,Live.seenValue,Live.since=item,item.value,now
return
end
if now - Live.since<lot.rest or Live.item==item and Live.value==item.value then return end
if not Live.lot then
local state=lot.snap(item)
if not state then
Live.item,Live.value,item.tip=item,item.value,lot.none
return
end
Live.lot,Live.state=lot,state
end
Live.show(item,Live.state)
end
function Live.keep(item)
local lot=item.lot
if Live.lot and(Live.lot~=lot or not lot.valid(Live.state))then Live.drop()end
local state=Live.state or lot.snap(item)
if not state then return note(lot.none)end
Live.lot,Live.state=lot,state
if item.keep(state,item)==false then
Live.drop()
Live.item,Live.value,item.tip=item,item.value,lot.miss
return
end
Live.lot,Live.state=nil,nil
Live.item,Live.value,item.tip=item,item.value,lot.kept or "Ist jetzt fest dran."
if lot.done then lot.done(state)end
end
local function turn(item,step)
if item.kind=="choice" then
item.value=if item.bar then math.clamp(item.value+step,1,#item.options)else(item.value - 1+step)% #item.options+1
if item.fn then item.fn(item.value)end
elseif item.kind=="toggle" then
item.on=not item.on
item.fn(item.on)
end
end
local function use(item)
if item.lot then
table.insert(jobs,item)
elseif item.kind=="action" then
later(item.fn)
elseif item.kind=="link" then
table.insert(menu.stack,item.page)
clampRow(item.page)
if item.page.enter then later(item.page.enter)end
else
turn(item,1)
end
end
local function goBack()
menu.left=now
if #menu.stack>1 then table.remove(menu.stack)else
menu.open=false
ding.play()
end
end
local holding,holdNext=nil,0
local function repeated(name,down)
if not down then
if holding==name then holding=nil end
return false
end
if holding~=name then
holding,holdNext=name,now+380
return true
end
if now>=holdNext then
holdNext=now+55
return true
end
return false
end
local BLOCK,MENU_PADS={},{}
for name in string.gmatch("GAME_MENU_UP GAME_MENU_DOWN GAME_MENU_LEFT GAME_MENU_RIGHT GAME_MENU_ACCEPT GAME_MENU_CANCEL GAME_MENU_OPTION GAME_MENU_TAB_LEFT "
.. "GAME_MENU_TAB_RIGHT FRONTEND_UP FRONTEND_DOWN FRONTEND_LEFT FRONTEND_RIGHT FRONTEND_ACCEPT FRONTEND_CANCEL FRONTEND_X FRONTEND_Y FRONTEND_PAUSE "
.. "FRONTEND_PAUSE_ALTERNATE CELLPHONE_CANCEL PHONE MAP HUD_SPECIAL","%S+")do table.insert(MENU_PADS,vise.joaat("INPUT_" .. name))end
for name in string.gmatch("ACCURATE_AIM AIM ATTACK ATTACK2 CATALOG_PATH CONTEXT CONTEXT_A CONTEXT_B CONTEXT_X CONTEXT_Y COVER DETONATE DIVE DUCK ENTER JUMP "
.. "INTERACT_HIT_CARRIABLE INTERACTION_MENU INTERACT_LOCKON LOCKON LOOT LOOK_BEHIND MELEE_ATTACK MELEE_ATTACK_HEAVY MELEE_ATTACK_LIGHT MELEE_BLOCK MELEE_COUNTER "
.. "MELEE_GRAPPLE MELEE_GRAPPLE_ATTACK NEXT_CAMERA NEXT_WEAPON PREV_WEAPON OPEN_WHEEL_MENU PICKUP PICKUP_CARRIABLE PICKUP_CARRIABLE2 QUICK_EQUIP_ITEM RELOAD "
.. "REVEAL_HUD PLAYER_MENU CHARACTER_WHEEL SWITCH_SHOULDER SCRIPT_LB SCRIPT_RB SCRIPT_LS SCRIPT_RS SCRIPT_LT SCRIPT_RT SKIP_CUTSCENE SPECIAL_ABILITY "
.. "SPECIAL_ABILITY_PC SPECIAL_ABILITY_SECONDARY THROW THROW_GRENADE TOGGLE_HOLSTER WEAPON_SPECIAL WEAPON_SPECIAL_TWO WHISTLE "
.. "SELECT_ITEM_WHEEL SELECT_NEXT_WEAPON SELECT_PREV_WEAPON SELECT_NEXT_WHEEL SELECT_QUICKSELECT_DUALWIELD SELECT_QUICKSELECT_MELEE_NO_UNARMED "
.. "SELECT_QUICKSELECT_PRIMARY_LONGARM SELECT_QUICKSELECT_SECONDARY_LONGARM SELECT_QUICKSELECT_SIDEARMS_LEFT SELECT_QUICKSELECT_SIDEARMS_RIGHT "
.. "SELECT_QUICKSELECT_THROWN SELECT_QUICKSELECT_UNARMED SELECT_WEAPON_AUTO_RIFLE SELECT_WEAPON_HANDGUN SELECT_WEAPON_HEAVY SELECT_WEAPON_MELEE "
.. "SELECT_WEAPON_SHOTGUN SELECT_WEAPON_SMG SELECT_WEAPON_SNIPER SELECT_WEAPON_SPECIAL SELECT_WEAPON_UNARMED VEH_AIM VEH_ATTACK VEH_ATTACK2 VEH_CIN_CAM "
.. "VEH_DUCK VEH_EXIT VEH_HANDBRAKE VEH_HEADLIGHT VEH_HORN VEH_JUMP VEH_LOOK_BEHIND VEH_NEXT_RADIO VEH_PREV_RADIO VEH_RADIO_WHEEL VEH_ROOF VEH_OPEN_VEHICLE_MENU "
.. "VEH_PASSENGER_AIM VEH_PASSENGER_ATTACK VEH_SELECT_NEXT_WEAPON VEH_SELECT_PREV_WEAPON VEH_TOGGLE_HOLSTER","%S+")do table.insert(BLOCK,vise.joaat("INPUT_" .. name))end
local BLOCK_TYPING={}
for _,name in{
"INPUT_MOVE_LR","INPUT_MOVE_UD","INPUT_ENTER","INPUT_VEH_EXIT","INPUT_DUCK","INPUT_COVER","INPUT_RELOAD",
"INPUT_ATTACK","INPUT_AIM","INPUT_MELEE_ATTACK_LIGHT","INPUT_MELEE_ATTACK_HEAVY","INPUT_VEH_HORN",
"INPUT_VEH_ACCELERATE","INPUT_VEH_BRAKE","INPUT_VEH_MOVE_LR","INPUT_VEH_MOVE_UD","INPUT_VEH_HANDBRAKE",
}do table.insert(BLOCK_TYPING,vise.joaat(name))end
local function block(list)
for _,control in list do N("cZ",0,control,true)end
end
local GAS,BRAKE,SPRINT=vise.joaat("INPUT_VEH_ACCELERATE"),vise.joaat("INPUT_VEH_BRAKE"),vise.joaat("INPUT_SPRINT")
local function lockKeys()
block(BLOCK)
for _,control in MENU_PADS do
N("cZ",0,control,true)
N("cZ",2,control,true)
end
if not input.is_down("W")then N("cZ",0,GAS,true)end
if not input.is_down("S")then N("cZ",0,BRAKE,true)end
if not input.is_down("SHIFT")then N("cZ",0,SPRINT,true)end
end
local function quiet()
if menu.open or ask then
menu.hush=now+300
elseif now<(menu.hush or 0)then
for _,key in{"BACK","ENTER","NUMPAD0","NUMPAD5"}do
if input.is_down(key)then menu.hush=now+300 end
end
if input.pad_is_down("A")or input.pad_is_down("B")then menu.hush=now+300 end
end
if now<(menu.hush or 0)then lockKeys()end
end
local TYPE={}
for i=0,25 do table.insert(TYPE,{string.char(65+i),string.char(97+i)})end
for i=0,9 do table.insert(TYPE,{tostring(i),tostring(i)})end
table.insert(TYPE,{"SPACE"," "})
table.insert(TYPE,{0xBD,"_"})
local function typing()
local a=ask
for _,k in TYPE do
if input.just_pressed(k[1])and #a.text<60 then
a.text ..=if input.is_down("SHIFT")then string.upper(k[2])else k[2]
end
end
if input.just_pressed("BACK")then a.text=string.sub(a.text,1,-2)end
if input.just_pressed("DELETE")or input.pad_just_pressed("B")then
ask=nil
elseif input.just_pressed("ENTER")and a.text~="" then
ask=nil
later(function()a.fn(a.text)end)
end
end
local home
local function openMenu()
ding.play()
menu.open=not menu.open
menu.since=now
if menu.open and #menu.stack==0 then menu.stack={home}end
end
local function steer()
quiet()
if ask then
block(BLOCK_TYPING)
return typing()
end
local pad=input.pad_is_down("LB")and input.pad_just_pressed("DPAD_RIGHT")
if input.just_pressed(KEY_MENU)or pad then return openMenu()end
if not menu.open then return end
local p=current()
clampRow(p)
if repeated("up",input.is_down("UP")or input.is_down("NUMPAD8")or input.pad_is_down("DPAD_UP"))then move(-1)end
if repeated("down",input.is_down("DOWN")or input.is_down("NUMPAD2")or input.pad_is_down("DPAD_DOWN"))then move(1)end
local item=p.items[p.at]
if item and item.kind=="choice" then
if repeated("left",input.is_down("LEFT")or input.is_down("NUMPAD4")or input.pad_is_down("DPAD_LEFT"))then turn(item,-1)end
if repeated("right",input.is_down("RIGHT")or input.is_down("NUMPAD6")or input.pad_is_down("DPAD_RIGHT"))then turn(item,1)end
else
if repeated("left",input.is_down("LEFT")or input.pad_is_down("DPAD_LEFT"))then menu.section(-1)end
if repeated("right",input.is_down("RIGHT")or input.pad_is_down("DPAD_RIGHT")and not input.pad_is_down("LB"))then menu.section(1)end
end
if input.just_pressed("ENTER")or input.just_pressed("NUMPAD5")or input.pad_just_pressed("A")then
item=p.items[p.at]
if item and item.kind~="info" then use(item)end
elseif input.just_pressed("BACK")or input.just_pressed("NUMPAD0")or input.pad_just_pressed("B")then
goBack()
end
end
local THEMES,DESIGNS,help,hud,setLook
do
THEMES={
{"Neon",{1,0.2,0.6},{0.42,0.2,0.95},{0.25,0.92,1}},
{"Sonnenuntergang",{1,0.45,0.2},{0.8,0.12,0.5},{1,0.82,0.35}},
{"Ozean",{0.08,0.5,0.95},{0.05,0.25,0.6},{0.35,1,0.85}},
{"Dschungel",{0.1,0.68,0.36},{0.03,0.32,0.3},{0.8,1,0.35}},
{"Lava",{0.92,0.15,0.12},{0.42,0.04,0.12},{1,0.65,0.2}},
{"Gold",{0.8,0.56,0.14},{0.32,0.2,0.07},{1,0.88,0.5}},
{"Eis",{0.42,0.52,0.7},{0.16,0.2,0.34},{0.85,0.96,1}},
}
local ICONS={
["Spieler"]="204333251424542405137513",
["Waffen"]="017372121432541116220711",
["Fahrzeug spawnen"]="302803325332",
["Mein Fahrzeug"]="214112166216031523437315",
["Tuning"]="00235023223613115311",
["Personen spawnen"]="102250220383062236226622",
["Geld"]="30281121512102211321531224116413751116215611",
["Bodyguards"]="0085156126413721",
["Person im Visier"]="3022112151211215621503123322731226413721",
["Teleport und No-Clip"]="204211146114221552153424",
["Welt, Zeit und Wetter"]="00113028701121165116121462140312731207117711",
["Spaß und Chaos"]="403131312232131153213431253116311711",
["Animationen"]="206222256226052255121721",
["Einstellungen"]="20115011116102315231131163111411641105315531166127115711",
["Suchen"]="1041012141210213521514124412252165137612",
["Alle Schalter aus"]="30241112611202147214151265122642",
["Kleidung"]="214701226122",
["Tattoos"]="512242222332145107210611",
["Verwandeln"]="01220433612254333321",
["Fahrkamera"]="0264112141216322",
["Autopilot und Drift"]="204111410217624274210662",
["Bau-Modus"]="0333436305437512",
["Zombie-Modus"]="20421353042264222611441135112551",
["Grafik"]="008107810018701852122511165124413311",
["Freie Kamera"]="0281078102167216342221416131",
}
DESIGNS={
{"Neonröhre",w=500,top=128,title=34,row=38,r=18,{1,0.18,0.6},{0.42,0.04,0.32},{0.2,0.9,1}},
{"Miami bei Nacht",w=500,top=190,title=36,row=38,r=0,{1,0.25,0.6},{1,0.58,0.3},{1,0.82,0.4}},
{"Cyber",w=500,top=82,title=0,row=38,r=0,rail=58,{0.2,0.9,1},{0.03,0.2,0.28},{0.71,1,0.23}},
{"Schlank",w=420,top=62,title=0,row=34,r=14,{1,0.25,0.64},{0.55,0.36,1},{0.78,0.6,1}},
{"Skyline",w=500,top=112,title=34,row=38,r=0,{1,0.2,0.6},{0.42,0.2,0.95},{0.25,0.92,1}},
}
help={}
local MAIN,DEEP,GLOW=DESIGNS[1][2],DESIGNS[1][3],DESIGNS[1][4]
local WHITE,GREY,NIGHT,BLACK={1,1,1},{0.7,0.69,0.8},{0.045,0.035,0.085},{0.02,0.015,0.045}
local style={right=false,size=1,glass=0.95,glow=true,anim=true,d=DESIGNS[1],at=1}
function setLook(S)
style.at=if DESIGNS[S.design] then S.design else 1
style.d=DESIGNS[style.at]
local t=THEMES[S.color - 1] or style.d
MAIN,DEEP,GLOW=t[2],t[3],t[4]
style.right=S.side==2
style.size=0.45+0.05*S.scale
style.glass=({0.96,0.86,0.7})[S.glass] or 0.96
style.glow,style.anim=S.glow,S.anim
end
hud={speed=nil,coords=nil,noclip=false}
local fade=1
local function mix(a,b,k)return{a[1]+(b[1] - a[1])*k,a[2]+(b[2] - a[2])*k,a[3]+(b[3] - a[3])*k}end
local function rect(x,y,w,h,c,a,r)ui.draw_rect(x,y,w,h,c[1],c[2],c[3],a*fade,r or 0)end
local function line(x1,y1,x2,y2,c,a,thick)ui.draw_line(x1,y1,x2,y2,c[1],c[2],c[3],a*fade,thick)end
local function frame(x,y,w,h,c,a,r,thick)
ui.draw_rect_outline(x,y,w,h,c[1],c[2],c[3],a*fade,r or 0,thick or 1)
end
local function blend(x,y,w,h,c,a,d,b,way)
if ui.draw_rect_gradient(x,y,w,h,c[1],c[2],c[3],a*fade,d[1],d[2],d[3],b*fade,way or 0)==false then
rect(x,y,w,h,c,math.max(a,b)*0.7)
end
end
local function write(x,y,text,size,c,weight,align,a)
a=(a or 1)*fade
if ui.draw_text_px(x,y,text,size,c[1],c[2],c[3],a,weight or 0,align or 0)==false then
ui.draw_text(x,y,text,c[1],c[2],c[3],a)
end
end
local function halo(x,y,w,h,c,a,r,s)
if not style.glow then return end
for i=1,7 do
local d=i*2.4*s
frame(x - d,y - d,w+d*2,h+d*2,c,a*0.5*(1 - i/8)^ 1.7,r+d,3.2*s)
end
end
local function neonText(x,y,text,size,c,weight,align,s,a)
if style.glow then
for _,ring in{{1.6,0.16},{3.6,0.08},{6.5,0.045}}do
for i=0,7 do
local t=i*0.785
write(x+math.cos(t)*ring[1]*s,y+math.sin(t)*ring[1]*s,text,size,c,weight,align,ring[2]*(a or 1))
end
end
end
write(x,y,text,size,mix(c,WHITE,0.82),weight,align,a)
end
local GLYPH={}
do
local function arc(out,cx,cy,rx,ry,from,to)
local n=math.ceil(math.abs(to - from)/15)
for i=0,n do
local a=math.rad(from+(to - from)*i/n)
table.insert(out,{cx+math.cos(a)*rx,cy+math.sin(a)*ry})
end
return out
end
local function glyph(name,w,...)GLYPH[name]={w=w,...}end
local zero=arc(arc({},0.25,0.25,0.25,0.25,180,360),0.25,0.75,0.25,0.25,0,180)
table.insert(zero,{0,0.25})
glyph("0",0.5,zero)
glyph("1",0.5,{{0.08,0.2},{0.3,0},{0.3,1}})
local two=arc({},0.25,0.26,0.25,0.26,190,395)
table.insert(two,{0,1})
table.insert(two,{0.5,1})
glyph("2",0.5,two)
glyph("3",0.5,arc(arc({},0.25,0.24,0.23,0.24,200,450),0.25,0.74,0.25,0.26,270,520))
glyph("4",0.5,{{0.38,1},{0.38,0},{0,0.7},{0.52,0.7}})
glyph("5",0.5,arc({{0.46,0},{0.06,0},{0.03,0.47}},0.24,0.68,0.26,0.32,225,515))
local six,nine={},{}
for i=0,8 do
local t=i/8
table.insert(six,{(1 - t)^ 2*0.4+2*t*(1 - t)*0.02,2*t*(1 - t)*0.22+t*t*0.69})
end
arc(six,0.25,0.69,0.25,0.31,180,540)
for i,q in six do nine[i]={0.5 - q[1],1 - q[2]}end
glyph("6",0.5,six)
glyph("7",0.5,{{0,0},{0.5,0},{0.17,1}})
glyph("8",0.5,arc({},0.25,0.235,0.21,0.235,0,360),arc({},0.25,0.735,0.25,0.265,0,360))
glyph("9",0.5,nine)
glyph("N",0.56,{{0,1},{0,0},{0.56,1},{0.56,0}})
glyph("E",0.42,{{0.42,0},{0,0},{0,1},{0.42,1}},{{0,0.5},{0.36,0.5}})
glyph("O",0.68,arc({},0.34,0.5,0.34,0.5,0,360))
end
local function big(x,top,text,h,c,align,a,thick,glow,gap)
local t=h*(thick or 0.17)
local k=h - t
gap=gap or h*0.09+t
local all=-gap
for i=1,#text do all+=GLYPH[string.sub(text,i,i)].w*k+gap end
x+=t/2 -(if align==2 then all+t elseif align==1 then(all+t)/2 else 0)
top+=t/2
local soft=glow and style.glow
for pass=if soft then 1 else 2,2 do
local px=x
for i=1,#text do
local g=GLYPH[string.sub(text,i,i)]
for _,path in g do
if type(path)=="table" then
local rest=0
for j,q in path do
local qx,qy,b=px+q[1]*k,top+q[2]*k,path[j+1]
if pass==2 then
if b then line(qx,qy,px+b[1]*k,top+b[2]*k,c,a or 1,t)end
rect(qx - t/2,qy - t/2,t,t,c,a or 1,t/2)
elseif b then
local dx,dy=px+b[1]*k - qx,top+b[2]*k - qy
local len,step=math.sqrt(dx*dx+dy*dy),h*0.11
while rest<=len do
local mx,my=qx+dx*rest/len,qy+dy*rest/len
for n=1,3 do
local r=t/2+glow*n*0.55
rect(mx - r,my - r,r*2,r*2,c,0.065 - n*0.012,r)
end
rest+=step
end
rest -=len
end
end
end
end
px+=g.w*k+gap
end
end
end
local function spaced(cx,y,text,size,gap,c,weight,s,a)
local widths,all={},-gap
for i=1,#text do
local w=ui.measure_text_px(string.sub(text,i,i),size,weight)
widths[i]=if w>0 then w else size*0.62
all+=widths[i]+gap
end
local x=cx - all/2
for i=1,#text do
neonText(x,y,string.sub(text,i,i),size,c,weight,0,s,a)
x+=widths[i]+gap
end
end
local function corners(x,y,w,h,s)
for _,p in{{x - 6*s,y - 6*s,1,1},{x+w+6*s,y+h+6*s,-1,-1}}do
local a,b=p[1],p[2]
rect(if p[3]>0 then a else a - 28*s,if p[4]>0 then b else b - 3*s,28*s,3*s,GLOW,1)
rect(if p[3]>0 then a else a - 3*s,if p[4]>0 then b else b - 28*s,3*s,28*s,GLOW,1)
end
end
local function panel(x,y,w,h,s)
local r=style.d.r*s
halo(x,y,w,h,MAIN,if style.at==4 then 0.25 elseif style.at==1 then 1 else 0.6,r,s)
rect(x,y,w,h,if style.at==3 then{0.02,0.04,0.07}else NIGHT,style.glass,r)
if style.at==1 then
frame(x,y,w,h,mix(MAIN,WHITE,0.45),1,r,3*s)
elseif style.at==3 then
frame(x,y,w,h,MAIN,0.55,0,1.5*s)
corners(x,y,w,h,s)
elseif style.at==4 then
frame(x,y,w,h,WHITE,0.14,r,1*s)
blend(x,y+r,4*s,(h - r*2)/2,MAIN,1,DEEP,1,1)
blend(x,y+h/2,4*s,(h - r*2)/2,DEEP,1,{0.2,0.9,1},1,1)
else
frame(x,y,w,h,MAIN,0.9,0,2*s)
blend(x,y,w,h*0.6,DEEP,0.16,DEEP,0,1)
end
end
local function split(text,most)
local lines,now_={},""
for word in string.gmatch(text,"%S+")do
if now_~="" and #now_+#word+1>most then
table.insert(lines,now_)
now_=word
else
now_=if now_=="" then word else now_ .. " " .. word
end
end
table.insert(lines,now_)
return lines
end
local CITY={
{0,30,34},{30,46,26},{60,24,40},{104,52,24},{126,36,34},{170,20,44},{212,40,28},{244,62,26},
{268,44,34},{306,74,28},{332,50,30},{366,66,24},{388,38,38},{430,58,28},{456,34,44},
}
local HEAD={}
HEAD[1]=function(x,y,w,h,s)
local a=1
if style.anim then
a=0.93+0.07*math.sin(now/900)
end
big(x+w/2,y+22*s,"NEON",50*s,mix(MAIN,WHITE,0.72+0.1*a),1,1,0.1,7*s,24*s)
spaced(x+w/2,y+88*s,"TRAINER",17*s,9*s,GLOW,1,s*0.7)
halo(x+26*s,y+h - 6*s,w - 52*s,2*s,GLOW,0.6,1*s,s*0.6)
rect(x+26*s,y+h - 6*s,w - 52*s,2.5*s,mix(GLOW,WHITE,0.6),1,1*s)
end
local PALM={{-34,8,-16,-10},{-26,24,-12,0},{-22,-18,-8,-14},{36,8,18,-10},{28,24,14,0},{26,-18,10,-14}}
local function palm(x,y,tall,s)
local ink={0.03,0.01,0.07}
for i=0,5 do
local a,b=i/6,(i+1)/6
line(x+math.sin(a*2.4)*6*s,y+tall*a,x+math.sin(b*2.4)*6*s,y+tall*b+1,ink,1,(4+i*0.4)*s)
end
for _,p in PALM do
line(x,y,x+p[3]*s,y+p[4]*s,ink,1,4.5*s)
line(x+p[3]*s,y+p[4]*s,x+p[1]*s,y+p[2]*s,ink,1,3.5*s)
end
end
HEAD[2]=function(x,y,w,h,s)
local ground=y+h*0.72
local violet,plum={0.11,0.04,0.27},{0.48,0.11,0.52}
blend(x,y,w,h*0.36,violet,1,plum,1,1)
blend(x,y+h*0.36,w,h*0.36,plum,1,mix(MAIN,DEEP,0.4),1,1)
local r,cx,cy=74*s,x+w/2,y+88*s
if style.glow then
for i=1,4 do rect(cx - r - i*6*s,cy - r - i*6*s,(r+i*6*s)*2,(r+i*6*s)*2,DEEP,0.09,r+i*6*s)end
end
rect(cx - r,cy - r,r*2,r*2,mix(GLOW,DEEP,0.25),1,r)
for i=0,5 do rect(cx - r,cy+(2+i*10)*s,r*2,(2+i*1.1)*s,mix(MAIN,plum,0.35),1)end
rect(x,ground,w,y+h - ground,{0.07,0.02,0.19},1)
local deep,grid=y+h - ground,mix(MAIN,{0.8,0.3,1},0.4)
local shift=if style.anim then(now/900)% 1 else 0
for i=0,6 do
local k=((i+shift)/7)^ 2.2
line(x,ground+deep*k,x+w,ground+deep*k,grid,0.35+0.5*k,1.4*s)
end
for i=-11,11 do
local from,to,k=cx+i*24*s,cx+i*96*s,1
if math.abs(to - cx)>w/2 then k=(w/2 - math.abs(from - cx))/math.abs(to - from)end
if k>0 then line(from,ground,from+(to - from)*k,ground+deep*k,grid,0.7,1.4*s)end
end
palm(x+56*s,y+66*s,92*s,s)
palm(x+w - 58*s,y+52*s,104*s,s)
big(cx+4*s,y+62*s,"NEON",54*s,{0.2,0.06,0.31},1,1,0.17)
big(cx,y+58*s,"NEON",54*s,mix(MAIN,WHITE,0.82),1,1,0.17,7*s)
write(cx+1.5*s,y+h - 30.5*s,"TRAINER VON RAICOON",16*s,BLACK,2,1)
write(cx,y+h - 32*s,"TRAINER VON RAICOON",16*s,WHITE,2,1)
end
HEAD[3]=function(x,y,w,h,s)
neonText(x+18*s,y+8*s,"NEON",36*s,MAIN,2,0,s*0.8)
local tw=ui.measure_text_px("NEON",36*s,2)
write(x+(28*s)+(if tw>0 then tw else 96*s),y+8*s,"TRAINER",36*s,WHITE,2)
rect(x,y+h - 2*s,w,1.5*s,MAIN,0.4)
if style.anim then
local k=(now/2600)% 1
blend(x+k*(w - 80*s),y+h - 3*s,80*s,3*s,GLOW,0,GLOW,1)
end
end
HEAD[4]=function()end
HEAD[5]=function(x,y,w,h,s)
blend(x,y,w,h,MAIN,1,DEEP,1)
blend(x,y,w,h,BLACK,0,BLACK,0.5,1)
local r=38*s
local sx,sy=x+w - 108*s,y+52*s
rect(sx - r*1.35,sy - r*1.35,r*2.7,r*2.7,GLOW,0.1,r*1.35)
rect(sx - r,sy - r,r*2,r*2,mix(GLOW,WHITE,0.25),0.85,r)
for i=0,4 do rect(sx - r,sy+(4+i*8)*s,r*2,(1.5+i*0.8)*s,mix(MAIN,DEEP,0.8),0.9)end
for i,b in CITY do
local top=y+h - b[2]*0.62*s
rect(x+b[1]*s,top,b[3]*s,y+h - top,BLACK,0.88)
for k=0,2 do
local on=math.sin((if style.anim then now else 0)/1700+i*2.3+k*1.9)>-0.35
if on and b[2]*0.62>14+k*9 then
rect(x+(b[1]+6+(i+k)% 3*6)*s,top+(6+k*9)*s,3*s,4*s,GLOW,0.75)
end
end
end
big(x+24*s,y+29*s,"NEON",33*s,{0.25,0.05,0.3},0,1,0.17)
big(x+21*s,y+26*s,"NEON",33*s,WHITE,0,1,0.17)
write(x+22*s,y+66*s,"TRAINER  3.5",15*s,WHITE,1)
end
local function keycap(x,y,key,text,s)
local w=(12+#key*8)*s
rect(x,y,w,20*s,WHITE,0.12,if style.at==3 then 0 else 4*s)
write(x+w/2,y+2*s,key,13*s,WHITE,1,1)
write(x+w+7*s,y+2*s,text,13*s,GREY)
end
local function drawIcon(icon,x,y,c,a,s)
for i=1,#icon,4 do
local q,b,w,h=string.byte(icon,i,i+3)
rect(x+(q - 48)*2*s,y+(b - 48)*2*s,(w - 48)*2*s,(h - 48)*2*s,c,a)
end
end
local function drawItem(item,x,top,w,on,s)
local d=style.d
local size=if style.at==4 then 16*s else 17*s
local ty,right=top+(d.row - 20)/2*s,x+w - 22*s
local mid=top+d.row/2*s
if item.head then
write(x+20*s,ty+3*s,item.label,14*s,GLOW,2)
local from=34+#item.label*8
blend(x+from*s,mid+3*s,w -(from+20)*s,1.5*s,GLOW,0.5,GLOW,0)
return
end
local left=x+24*s
local icon=ICONS[item.label]
if icon and current()==home and style.at~=3 then
local solid=on and(style.at==2 or style.at==5)
if style.at~=4 then rect(x+18*s,mid - 13*s,26*s,26*s,if solid then WHITE else MAIN,if solid then 0.95 else 0.26,6*s)end
drawIcon(icon,x+23*s,mid - 8*s,if solid then{0.3,0.08,0.4}else GLOW,1,s)
left=x+(if style.at==4 then 50 else 56)*s
end
local label=item.label
if item.lot and item.kind=="choice" then
local value=tostring(item.options[item.value])
local most=48 - math.min(#value,24)
if #label>most then label=string.sub(label,1,most - 2).. ".." end
end
if #label>46 then label=string.sub(label,1,44).. ".." end
write(left,ty,label,size,if item.kind=="info" then GREY else WHITE,if on then 1 else 0)
local round=if style.at==3 then 0 else 1
local hot=if on and style.at==2 then WHITE else GLOW
if item.kind=="toggle" then
local px=right - 42*s
if item.on and style.at==1 then halo(px,mid - 10*s,42*s,20*s,GLOW,0.5,10*s,s*0.6)end
rect(px,mid - 10*s,42*s,20*s,if item.on then hot else WHITE,if item.on then 0.95 else 0.16,10*s*round)
rect(if item.on then px+24*s else px+2*s,mid - 8*s,16*s,16*s,if item.on then BLACK else GREY,1,8*s*round)
elseif item.kind=="choice" then
local value=tostring(item.options[item.value])
if item.lot and #value>24 then value=string.gsub(string.sub(value,1,22),"[\192-\255]$","").. ".." end
if item.bar then
local k,px=(item.value - 1)/(#item.options - 1),right - 178*s
rect(px,mid - 2.5*s,110*s,5*s,WHITE,0.2,2.5*s*round)
rect(px,mid - 2.5*s,110*s*k,5*s,hot,1,2.5*s*round)
rect(px+110*s*k - 7*s,mid - 7*s,14*s,14*s,WHITE,1,7*s*round)
write(right,ty,value,size,hot,1,2)
elseif on and #item.options>1 then
write(right,ty,">",size,hot,2,2)
write(right - 18*s,ty,value,size,WHITE,1,2)
local tw=ui.measure_text_px(value,size,1)
if tw>0 then write(right - 26*s - tw,ty,"<",size,hot,2,2)end
else
write(right,ty,value,size,if on then WHITE else GLOW,if on then 1 else 0,2)
end
elseif item.swatch then
rect(right - 72*s,mid - 11*s,72*s,22*s,item.swatch,1,5*s*round)
frame(right - 72*s,mid - 11*s,72*s,22*s,WHITE,if on then 0.9 else 0.25,5*s*round,1.5*s)
elseif item.mark then
rect(right - 50*s,mid - 10*s,50*s,20*s,hot,0.95,5*s*round)
write(right - 25*s,mid - 8*s,"DRIN",13*s,BLACK,2,1)
elseif item.kind=="link" or item.arrow then
write(right,ty,">",size,if on then WHITE else GREY,1,2)
end
end
local function marker(x,top,w,h,s)
if style.at==1 then
halo(x+12*s,top+1*s,w - 24*s,h - 2*s,GLOW,0.8,10*s,s*0.8)
rect(x+12*s,top+1*s,w - 24*s,h - 2*s,GLOW,0.1,10*s)
frame(x+12*s,top+1*s,w - 24*s,h - 2*s,mix(GLOW,WHITE,0.6),1,10*s,2*s)
elseif style.at==2 then
blend(x+2*s,top,w - 4*s,h,MAIN,1,DEEP,1)
elseif style.at==3 then
rect(x,top,w,h,MAIN,0.14)
frame(x,top,w,h,MAIN,0.5,0,1*s)
rect(x,top,4*s,h,MAIN,1)
elseif style.at==4 then
rect(x+12*s,top+1*s,w - 24*s,h - 2*s,WHITE,0.12,9*s)
else
blend(x+8*s,top+1*s,w - 16*s,h - 2*s,MAIN,0.85,DEEP,0.4)
rect(x+8*s,top+1*s,4*s,h - 2*s,GLOW,1)
end
end
local function sections()
local list,at={},1
for i,item in home.items do
if item.kind=="link" and ICONS[item.label] then
table.insert(list,item)
if menu.stack[2]==item.page or #menu.stack==1 and home.at==i then at=#list end
end
end
return list,at
end
function menu.section(step)
if style.at~=3 then return end
local list,at=sections()
if #menu.stack>1 then at=(at - 1+step)% #list+1 end
menu.stack={home,list[at].page}
clampRow(list[at].page)
if list[at].page.enter then later(list[at].page.enter)end
end
local bar,barPage,barTime=0,nil,0
local menuEnd=nil
local function drawMenu(s,vw,vh)
s*=style.size
local d,p=style.d,current()
local open=if style.anim then math.clamp((now -(menu.since or 0))/180,0,1)else 1
fade=open
local rail=(d.rail or 0)*s
local w,row=d.w*s,d.row*s
local x=if style.right then vw - w - 48*s else 48*s+rail
x+=(1 - open)^ 2*40*s*(if style.right then 1 else -1)
local y=54*s
local n=#p.items
local rows=math.clamp(math.floor((vh/s - 54 - d.top - d.title - 130)/d.row),5,if style.at==4 then 13 else 12)
local shown=math.min(n,rows)
local first=math.clamp(p.at - rows//2,1,math.max(n - rows+1,1))
local item=p.items[p.at]
local text=if item then help[item.label] else nil
if item and item.lot then
text=item.tip
if not text and Live.on then
text=if Live.item==item and Live.lot then item.lot.hint or "Vorschau: Enter behält es, Rücktaste stellt zurück." else "Vorschau kommt gleich ..."
if item.options and #item.options>1 then text ..=" Links und rechts: Farbe." end
end
end
if not text and item then
text=if item.kind=="toggle" then "Enter schaltet an und aus."
elseif item.kind=="choice" then "Links und rechts ändern den Wert."
elseif item.kind=="link" then "Enter öffnet den Bereich." else "Enter führt es aus."
end
local lines=split(text or "",if style.at==4 then 52 else 62)
local list=y+(d.top+d.title+6)*s
local under=list+shown*row+6*s
local foot=(14+#lines*19)*s
local ends=if style.at==4 then 26 else 50
menuEnd=under+foot+ends*s
panel(x - rail,y,w+rail,menuEnd - y,s)
HEAD[style.at](x,y,w,d.top*s,s)
local count=p.at .. " / " .. n
if style.at==3 then
write(x+20*s,y+52*s,p.title,17*s,GLOW,1)
write(x+w - 20*s,y+52*s,count,15*s,GREY,0,2)
rect(x - rail,y,rail,menuEnd - y,BLACK,0.7)
rect(x - 1*s,y,1.5*s,menuEnd - y,MAIN,0.35)
local all,at=sections()
local fit=math.min(#all,math.floor((menuEnd - y - 12*s)/(40*s)))
local from=math.clamp(at - fit//2,1,#all - fit+1)
for i=0,fit - 1 do
local top,on=y+(8+i*40)*s,from+i==at
if on then
rect(x - rail,top,rail,36*s,GLOW,0.14)
rect(x - rail,top,4*s,36*s,GLOW,1)
end
drawIcon(ICONS[all[from+i].label],x - rail/2 - 8*s,top+10*s,if on then GLOW else MAIN,if on then 1 else 0.5,s)
end
elseif style.at==4 then
write(x+24*s,y+18*s,p.title,24*s,WHITE,2)
write(x+w - 24*s,y+24*s,count,15*s,GREY,0,2)
else
if style.at~=1 then
rect(x,y+d.top*s,w,d.title*s,BLACK,0.8)
blend(x,y+d.top*s,w,2.5*s,{0.2,0.9,1},1,MAIN,1)
end
write(x+20*s,y+(d.top+7)*s,p.title,18*s,WHITE,2)
write(x+w - 20*s,y+(d.top+9)*s,count,15*s,GLOW,1,2)
end
local want=p.at - first
if barPage~=p or not style.anim or math.abs(want - bar)>rows/2 then bar=want end
bar+=(want - bar)*math.clamp((now - barTime)/70,0,1)
barPage,barTime=p,now
if n>0 then marker(x,list+bar*row,w,row,s)end
for i=0,shown - 1 do drawItem(p.items[first+i],x,list+i*row,w,first+i==p.at,s)end
if n>rows then
local h=shown*row
rect(x+w - 7*s,list,3*s,h,WHITE,0.1,1.5*s)
local size=math.max(h*rows/n,24*s)
rect(x+w - 7*s,list+(h - size)*(first - 1)/(n - rows),3*s,size,GLOW,0.9,1.5*s)
end
blend(x+20*s,under,w - 40*s,1.5*s,MAIN,0.8,MAIN,0)
for i,l in lines do write(x+20*s,under+(8+(i - 1)*19)*s,l,15*s,GREY)end
local ky=under+foot+3*s
if style.at~=4 then
keycap(x+20*s,ky,"Pfeile","bewegen",s)
keycap(x+154*s,ky,"Enter","wählen",s)
keycap(x+272*s,ky,"Rücktaste","zurück",s)
ky+=24*s
end
write(x+w - 20*s,ky,"Raicoon",13*s,MAIN,2,2)
local rw=ui.measure_text_px("Raicoon",13*s,2)
write(x+w - 25*s -(if rw>0 then rw else 54*s),ky,"erstellt von",13*s,GREY,0,2)
write(x+20*s,ky,"NEON Trainer 3.5",13*s,GREY,0,0,0.7)
fade=1
end
local SPEEDO={}
local RED={1,0.16,0.2}
local revs=0
local function revShare()return math.clamp(revs/(hud.top or 8000),0,1)end
local function revText()return tostring(math.floor(revs/50+0.5)*50)end
local function revBar(x,y,w,s,c)
local k=revShare()
write(x,y,"U/min",14*s,GREY,1)
write(x+w,y,revText(),14*s,if k>0.88 then RED else WHITE,2,2)
for i=0,29 do
local from,on=i/30,i/30<k
local col=if from>=0.86 then RED else c
rect(x+w*from,y+21*s,w/30 - 2*s,6*s,if on then col elseif from>=0.86 then RED else WHITE,if on then 1 elseif from>=0.86 then 0.3 else 0.14,1*s)
end
end
local function ring(cx,cy,r,steps,k,thick,s,pick_)
for i=0,steps - 1 do
local a,b=2.356+4.712*i/steps,2.356+4.712*(i+1)/steps
local on=i/steps<k
local x1,y1,x2,y2=cx+math.cos(a)*r,cy+math.sin(a)*r,cx+math.cos(b)*r,cy+math.sin(b)*r
local c,dim=pick_(i/steps)
if on and style.glow then
line(x1,y1,x2,y2,c,0.12,thick*3.2)
line(x1,y1,x2,y2,c,0.2,thick*2.1)
end
line(x1,y1,x2,y2,if on then mix(c,WHITE,0.3)elseif dim then c else WHITE,if on then 1 elseif dim then 0.35 else 0.13,thick)
end
end
SPEEDO[1]=function(vw,vh,s,text,k)
local cx,cy,r=vw - 160*s,vh - 170*s,108*s
local o=r+14*s
rect(cx - o,cy - o,o*2,o*2,NIGHT,0.88,o)
halo(cx - o,cy - o,o*2,o*2,MAIN,0.7,o,s*0.8)
frame(cx - o,cy - o,o*2,o*2,mix(MAIN,WHITE,0.45),1,o,2.5*s)
ring(cx,cy,r,60,k,6*s,s,function(at)return mix(GLOW,MAIN,at)end)
if hud.rpm then
ring(cx,cy,r - 17*s,44,revShare(),4*s,s,function(at)return if at>=0.86 then RED else mix(MAIN,GLOW,0.25),at>=0.86 end)
write(cx,cy+58*s,revText(),17*s,if revShare()>0.88 then RED else WHITE,2,1)
write(cx,cy+79*s,"U/min",13*s,GREY,1,1)
end
big(cx,cy - 36*s,text,50*s,mix(GLOW,WHITE,0.82),1,1,0.14,7*s)
write(cx,cy+24*s,"km/h",17*s,GREY,1,1)
end
SPEEDO[2]=function(vw,vh,s,text,k)
local more=if hud.rpm then 40*s else 0
local x,y,w,h=vw - 350*s,vh - 200*s - more,300*s,130*s
panel(x,y,w,h+more,s)
big(x+188*s,y+20*s,text,50*s,mix(MAIN,WHITE,0.82),2,1,0.15,7*s)
write(x+200*s,y+50*s,"km/h",19*s,GLOW,1)
for i=0,19 do
local on,tall=i/20<k,(14+i*0.9)*s
local px,base=x+(20+i*12.6)*s,y+h - 12*s
line(px,base,px+tall*0.45,base - tall,if on then mix(MAIN,GLOW,i/19)else WHITE,if on then 1 else 0.14,7*s)
end
if hud.rpm then revBar(x+18*s,y+h - 1*s,w - 36*s,s,GLOW)end
end
SPEEDO[3]=function(vw,vh,s,text,k)
local more=if hud.rpm then 38*s else 0
local x,y,w,h=vw - 360*s,vh - 190*s - more,300*s,116*s
panel(x,y,w,h+more,s)
write(x+18*s,y+14*s,"TEMPO",14*s,GLOW,2)
write(x+18*s,y+34*s,"km/h",16*s,GREY)
big(x+w - 18*s,y+18*s,text,50*s,mix(MAIN,WHITE,0.82),2,1,0.13,6*s)
for i=0,23 do
local on=i/24<k
rect(x+(18+i*11)*s,y+84*s,8*s,16*s,if on then(if i>18 then GLOW else MAIN)else WHITE,if on then 1 else 0.12)
end
if hud.rpm then revBar(x+18*s,y+108*s,w - 36*s,s,MAIN)end
end
SPEEDO[4]=function(vw,vh,s,text,k)
local right,y,w=vw - 56*s,vh -(if hud.rpm then 166 else 130)*s,200*s
big(right - 46*s,y+14*s,text,46*s,BLACK,2,1,0.14)
big(right - 48*s,y+12*s,text,46*s,WHITE,2,1,0.14)
write(right+1*s,y+39*s,"km/h",16*s,BLACK,1,2,0.7)
write(right,y+38*s,"km/h",16*s,WHITE,1,2)
rect(right - w,y+70*s,w,4*s,BLACK,0.55,2*s)
if k>0 then
halo(right - w,y+70*s,w*k,4*s,DEEP,0.7,2*s,s*0.7)
blend(right - w,y+70*s,w*k,4*s,MAIN,1,mix(DEEP,{0.2,0.9,1},k),1)
end
if hud.rpm then
rect(right - w - 8*s,y+80*s,w+16*s,36*s,BLACK,0.45,8*s)
revBar(right - w,y+82*s,w,s,DEEP)
end
end
SPEEDO[5]=function(vw,vh,s,text,k)
local more=if hud.rpm then 38*s else 0
local x,y,w=vw - 330*s,vh - 190*s - more,280*s
panel(x,y,w,120*s+more,s)
big(x+174*s,y+20*s,text,48*s,WHITE,2,1,0.15)
write(x+186*s,y+48*s,"km/h",18*s,GLOW,1)
for i=0,24 do
local tall,on=(8+i*0.5)*s,i/25<k
rect(x+(18+i*10)*s,y+108*s - tall,7*s,tall,if on then mix(GLOW,MAIN,i/24)else WHITE,if on then 1 else 0.12,2*s)
end
if hud.rpm then revBar(x+18*s,y+114*s,w - 36*s,s,GLOW)end
end
ui.on_hud(function()
local vw,vh=ui.viewport_size()
if vw<=0 or vh<=0 then return end
local s=vh/1080
fade=1
if hud.holo then
for n,ring in hud.holo do
for i=1,#ring - 1 do
local a,b=ring[i],ring[i+1]
if a and b then
local x1,y1,x2,y2=a[1]*vw,a[2]*vh,b[1]*vw,b[2]*vh
line(x1,y1,x2,y2,GLOW,if n==3 then 0.25 else 0.12,9*s)
line(x1,y1,x2,y2,mix(GLOW,WHITE,0.4),if n==3 then 0.95 else 0.5,2*s)
end
local up=n==1 and i % 4==1 and hud.holo[2][i]
if a and up then line(a[1]*vw,a[2]*vh,up[1]*vw,up[2]*vh,GLOW,0.3,1.5*s)end
end
end
end
if hud.stage then
local C,g={0.008,0.008,0.012},hud.stage
local fx,fy=vw*0.1,vh*0.12
local x0,y0,x1,y1=g[1]*vw,g[2]*vh,g[3]*vw,g[4]*vh
rect(0,0,x0 - fx,vh,C,1)
rect(x1+fx,0,vw - x1 - fx,vh,C,1)
rect(x0 - fx,0,x1 - x0+2*fx,y0 - fy,C,1)
rect(x0 - fx,y1+fy,x1 - x0+2*fx,vh - y1 - fy,C,1)
blend(x0 - fx,y0 - fy,fx,y1 - y0+2*fy,C,1,C,0,0)
blend(x1,y0 - fy,fx,y1 - y0+2*fy,C,0,C,1,0)
blend(x0 - fx,y0 - fy,x1 - x0+2*fx,fy,C,1,C,0,1)
blend(x0 - fx,y1,x1 - x0+2*fx,fy,C,0,C,1,1)
end
if ask then
local x,y=vw/2 - 320*s,vh/2 - 90*s
panel(x,y,640*s,180*s,s)
write(x+24*s,y+18*s,ask.title,20*s,GLOW,2)
rect(x+24*s,y+62*s,592*s,50*s,WHITE,0.08,6*s)
frame(x+24*s,y+62*s,592*s,50*s,GLOW,0.8,6*s,1.5*s)
write(x+40*s,y+72*s,ask.text ..(if now % 1000<550 then "|" else ""),26*s,WHITE,1)
keycap(x+24*s,y+138*s,"Enter","fertig",s)
keycap(x+150*s,y+138*s,"Entf","abbrechen",s)
elseif menu.open then
drawMenu(s,vw,vh)
end
local k=s*style.size
local tx,ty=if style.right then vw - 48*k else 48*k,54*k
k=s*math.max(style.size,0.8)
if menu.open and menuEnd then
ty=menuEnd+14*k
if ty+#toasts*32*k>vh - 185*s then
tx+=(style.d.w+(style.d.rail or 0)+22)*s*style.size*(if style.right then -1 else 1)
ty=54*k
end
end
for i,t in toasts do
fade=math.clamp((t.till - now)/300,0,1)*math.clamp((now - t.born)/150,0.05,1)
local text=if t.count>1 then t.text .. "  x" .. t.count else t.text
local tw=ui.measure_text_px(text,14*k,1)
if tw<=0 then tw=#text*7.6*k end
local w,h=tw+28*k,27*k
local x,top=if style.right then tx - w else tx,ty+(i - 1)*32*k
rect(x,top,w,h,NIGHT,0.9,if style.at==3 then 0 else 5*k)
rect(x,top+5*k,3*k,h - 10*k,GLOW,1,1.5*k)
write(x+14*k,top+5*k,text,14*k,WHITE,1)
end
fade=1
if hud.cam then
local h=24*#hud.cam+16
rect(28*s,vh -(h+28)*s,520*s,h*s,NIGHT,0.8,8*s)
frame(28*s,vh -(h+28)*s,520*s,h*s,MAIN,0.7,8*s,1.5*s)
for i,t in hud.cam do write(44*s,vh -(h+20)*s+(i - 1)*24*s,t,15*s,if i==1 then GLOW else WHITE,if i==1 then 2 else 0)end
elseif hud.pose then
local h=24*#hud.pose+16
local x,y=if style.right then 28*s else vw - 448*s,vh -(h+28)*s
rect(x,y,420*s,h*s,NIGHT,0.8,8*s)
frame(x,y,420*s,h*s,MAIN,0.7,8*s,1.5*s)
for i,t in hud.pose do write(x+16*s,y+(8+(i - 1)*24)*s,t,15*s,if i==1 then GLOW else WHITE,if i==1 then 2 else 0)end
elseif hud.speed then
revs=if hud.rpm then revs+(hud.rpm - revs)*0.45 else 0
SPEEDO[style.at](vw,vh,s*math.max(style.size,0.6),tostring(math.floor(hud.speed+0.5)),math.clamp(hud.speed/300,0,1))
end
if hud.game then
local g,w,x,y=hud.game,340*s,vw/2 - 170*s,54*s
rect(x,y,w,104*s,NIGHT,0.85,10*s)
frame(x,y,w,104*s,GLOW,0.8,10*s,1.5*s)
write(vw/2,y+8*s,g[1],15*s,GLOW,2,1)
big(vw/2,y+30*s,g[2],38*s,WHITE,2,1,0.12)
write(vw/2,y+77*s,g[3],14*s,WHITE,0,1)
if g[4] then rect(x+12*s,y+97*s,(w - 24*s)*g[4],3*s,mix(GLOW,MAIN,g[4]),1,1.5*s)end
end
if hud.fps then
local f,goal,level=hud.fps[1],hud.fps[2],hud.fps[3]
local text=f .. " FPS"
local extra=if level then(if level>0 then "Automatik " .. level .. "/8" else "Automatik")else nil
local w=(if extra then 178 else 84)*s
local x=if style.right then 14*s else vw - w - 14*s
rect(x,12*s,w,26*s,NIGHT,0.8,6*s)
rect(x,17*s,3*s,16*s,GLOW,1,1.5*s)
write(x+12*s,16*s,text,15*s,if f>=goal*0.94 then{0.35,1,0.5}elseif f>=goal*0.7 then{1,0.8,0.2}else RED,2)
if extra then write(x+w - 10*s,17*s,extra,13*s,WHITE,0,2)end
end
if hud.aim then
local x,y=vw/2,vh/2
frame(x - 9*s,y - 9*s,18*s,18*s,GLOW,0.95,9*s,2*s)
rect(x - 1.5*s,y - 1.5*s,3*s,3*s,WHITE,1,1.5*s)
end
for _,m in hud.marks or{}do
local x,y=m[1]*vw,m[2]*vh
rect(x - 11*s,y - 11*s,22*s,22*s,NIGHT,0.85,11*s)
frame(x - 11*s,y - 11*s,22*s,22*s,GLOW,1,11*s,2*s)
write(x,y - 9*s,tostring(m[3]),14*s,WHITE,1,1)
end
if hud.coords then
rect(vw/2 - 190*s,12*s,380*s,32*s,NIGHT,0.85,8*s)
frame(vw/2 - 190*s,12*s,380*s,32*s,MAIN,0.5,8*s,1.5*s)
write(vw/2,19*s,hud.coords,16*s,WHITE,0,1)
end
if hud.noclip then
rect(vw/2 - 60*s,50*s,120*s,30*s,MAIN,0.9,8*s)
write(vw/2,55*s,"NO-CLIP",18*s,WHITE,2,1)
end
end)
end
local vh={}
local kinds,byKey={},nil
for _,g in D.vehicles do for _,name in ipairs(g)do kinds[name]="vehicle" end end
function vh.find_model(name)
local kind=kinds[name]
if kind then return vise.mm3_64(name),kind end
return nil
end
function vh.model_key(e)return N("aS",e)end
function vh.model_name(key)
if not byKey then
byKey={}
for name in kinds do byKey[vise.mm3_64(name)]=name end
end
return byKey[key]
end
local function forget()byKey=nil end
local function load(key,stop)
N("f2",key)
for _=1,80 do
if N("eZ",key)then return true end
if stop and stop()then break end
WAIT(100)
end
N("f4",key)
return false
end
vh.look={ok=false,next=0}
function vh.near(at,radius,kind)
local found={}
local set=N("c5",true)
if set then
N("bK",at,radius,set,kind+1)
for i=0,math.min(N("c8",set)or 0,200)- 1 do
local item=N("c7",i,set)
local e=if kind==1 then N("cR",item)else N("cQ",item)
if e then table.insert(found,e)end
end
N("c6",set)
end
if #found>0 then
if not vh.look.ok then vise.log("NEON Trainer: Umkreis geht, " .. #found .. " gefunden")end
vh.look.ok=true
elseif not vh.look.ok and now>=vh.look.next then
vh.look.next=now+15000
for i=0,math.min(N("hI",kind)or 0,220)- 1 do
local e=N("hJ",kind,i)
if e then table.insert(found,e)end
end
if #found>0 then vise.log("NEON Trainer: Umkreis geht nicht, nehme die langsame Liste")end
end
return found
end
local function carsNear(at,radius,key)
local found={}
for _,v in vh.near(at,radius,1)do
if N("aK",v)and vh.model_key(v)==key then found[v]=true end
end
return found
end
vh.own={}
local function tracked(what,key,at,heading)
local id=nil
for _=1,40 do
id=N(what,key,at,heading)
if id==nil then return nil,false end
if id~=0 then break end
WAIT(50)
end
if id==0 then return nil,true end
for _=1,160 do
WAIT(25)
local state,e=N("h4",id)
if state~=1 then
N("h3",id)
if state==2 and e then vh.own[e]=true end
return if state==2 then e else nil,true
end
end
N("h3",id)
return nil,true
end
function vh.spawn_vehicle(key,at,heading,stop)
if not load(key,stop)then return nil end
at={x=at.x,y=at.y,z=at.z+0.5}
local new,able=tracked("h6",key,at,heading)
if able then
N("f4",key)
if new then N("b4",new,true,true)end
return new,false
end
local before,made=carsNear(at,25,key),nil
for _=1,40 do
local taken=N("h5",key,at,heading)
if taken==1 then made=true end
if taken~=0 then break end
WAIT(50)
end
local car=nil
if made then
for _=1,30 do
WAIT(100)
for v in carsNear(at,25,key)do
if not before[v] then car=v end
end
if car then break end
end
end
N("f4",key)
if car then N("b4",car,true,true)end
return car,made
end
local mine_peds={}
local function closestPed(at,radius)
local out=buffer.create(16)
if N("d6",at,radius,true,true,out,false,false,false,false)then
local ped=buffer.readstring(out,0,16)
if vise.native.handle_valid(ped)then return ped end
end
return nil
end
function vh.spawn_ped(key,at,heading)
local new,able=tracked("h2",key,at,heading)
if able then
if new then
mine_peds[new]=true
N("b4",new,true,true)
end
return new
end
if N("h1",key,at,heading)~=1 then return nil end
for _=1,60 do
WAIT(100)
local ped=closestPed(at,3.0)
if ped and not mine_peds[ped] and ped~=N("eK")and vh.model_key(ped)==key then
mine_peds[ped]=true
N("b4",ped,true,true)
return ped
end
end
return nil
end
local gone={}
function vh.delete_entity(e)
if not e or gone[e] or not N("aK",e)then return false end
local me=N("eK")
if e==me or e==N("d9",me,false)then return false end
gone[e]=true
N("b4",e,true,true)
local b=handleBuffer(e)
N("aJ",b)
if buffer.readstring(b,0,16)~=ZERO then
N("bI",e,false)
N("b7",e,false,false,false)
N("bJ",e)
end
return true
end
function vh.give_weapon(ped,hash,fit)return N("hE",ped,hash,1,fit or 2)==1 end
local S={
god=false,never=false,police=false,ignore=false,ragdoll=false,invisible=false,stamina=false,
run=1,jump=false,ammo=false,explosive=false,onehit=false,carGod=false,carFix=false,power=1,
getIn=true,replace=false,traffic=3,people=3,nitro=false,tyres=false,lamps=false,wheels=false,regen=false,armour=false,focus=false,aimslow=1,breath=false,
indoors=false,belt=false,clean=false,gun=1,carClean=false,carKeys=false,zones=false,
design=1,color=1,scale=11,side=1,glass=1,glow=true,anim=true,preview=true,sound=3,flee=false,speedo=false,coords=false,guardGun=1,
noCops=false,
}
for k,v in pairs(store.get("settings",{}))do
if type(v)==type(S[k])then S[k]=v end
end
local live={noclip=false,slow=1,gravity=1,clock=false,weather=1,hour=13}
local function keep()store.set("settings",S)end
local RUN={1.0,1.15,1.25,1.5,2.0}
local POWER={0.0,2.0,5.0,10.0,20.0}
local DENSITY={0.0,0.5,1.0,2.0,3.0}
local SPEED={1.0,0.75,0.5,0.25,0.1}
for key,list in pairs({run=RUN,power=POWER,traffic=DENSITY,people=DENSITY})do
if not list[S[key]] then S[key]=(key=="run" or key=="power")and 1 or 3 end
end
local function me()return N("eK")end
local function car()return N("d9",me(),false)end
local function there(e)return e~=nil and not gone[e] and N("aK",e)end
local function alive(e)return there(e)and not N("b1",e)end
local function where(e)return N("aN",e,true)end
local function ahead(x,y)return N("aW",me(),{x=x,y=y,z=0})end
local function facing()return N("aP",me())end
local function put(e,p)N("b9",e,p,false,false,false,0.0)end
local function distance(a,b)return math.sqrt((a.x - b.x)^ 2+(a.y - b.y)^ 2+(a.z - b.z)^ 2)end
local function nice(name)return(name:gsub("_"," "):gsub("^%l",string.upper))end
local function inCar(f)
return function()
local v=car()
if not v then return note("Du sitzt in keinem Fahrzeug")end
f(v)
end
end
local function aimedAt()
local out=buffer.create(16)
if N("eF",N("eI"),out)then
local e=buffer.readstring(out,0,16)
if e~=ZERO and there(e)then return e end
end
return nil
end
local maxStars
local function clearStars()N("eE",me())end
local OFF={
god=function()
N("bE",me(),false)
N("b6",me(),true)
end,
never=function()
N("c9",me(),false)
N("eN",maxStars or 5)
end,
police=function()N("eQ",me(),false)end,
ignore=function()N("eM",me(),false)end,
ragdoll=function()N("dU",me(),true)end,
invisible=function()N("bI",me(),true)end,
ammo=function()N("iA",me(),false)end,
noCops=function()N("dL",true)end,
}
local godCar
function OFF.carGod()
if there(godCar)then
N("bE",godCar,false)
N("fU",godCar,true)
N("gD",godCar,true)
end
godCar=nil
end
local function switch(page,label,key)
page:toggle(label,S[key],function(on)
S[key]=on
keep()
if not on and OFF[key] then OFF[key]()end
end)
end
local function pick(page,label,options,key,after)
page:choice(label,options,S[key],function(i)
S[key]=i
keep()
if after then after(i)end
end)
end
home=newPage("Hauptmenü")
local P={}
for _,p in ipairs({
{"player","Spieler"},{"weapons","Waffen"},{"cars","Fahrzeug spawnen"},{"mycar","Mein Fahrzeug"},
{"peds","Personen spawnen"},{"money","Geld"},{"clothes","Kleidung"},{"morph","Verwandeln"},{"guards","Bodyguards"},{"npc","Person im Visier"},
{"travel","Teleport und No-Clip"},{"world","Welt, Zeit und Wetter"},{"fun","Spaß und Chaos"},{"anim","Animationen"},{"cam","Freie Kamera"},{"gfx","Grafik"},{"screen","Einstellungen"},
})do
P[p[1]]=newPage(p[2])
home:link(p[2],P[p[1]])
end
local shelves={}
local function shelf(page,groups,add)
shelves[groups]=shelves[groups] or{}
for i,g in ipairs(groups)do
local sub=shelves[groups][i]
if not sub then
sub=newPage(g.title)
for _,item in ipairs(g)do add(sub,item)end
shelves[groups][i]=sub
end
page:link(string.format("%s (%d)",g.title,#g),sub)
end
end
local More={}
local function heal()
N("bD",me(),N("aR",me(),false),nil,false,false)
N("e9",me(),100.0)
end
local function fillFocus()N("eR",me(),0,100.0,true,false)end
local function fillArmour()
local p=me()
for zone=0,5 do
local most=N("e8",p,zone)
N("e7",p,most>0 and most or 100.0,zone,false)
end
end
local function cleanUp()
N("d2",me())
N("d3",me())
N("d4",me())
end
local FLAG={belt=6,drowns=211,stamina=540}
local tireless
local function setTireless(ped,on)
N("dX",ped,FLAG.stamina,on)
N("eA",ped,on and 0.0 or 1.0)
N("eB",ped,on and 10.0 or 1.0)
end
function OFF.stamina()
if there(tireless)then setTireless(tireless,false)end
tireless=nil
end
function OFF.breath()
N("eU",0,false)
N("dX",me(),FLAG.drowns,true)
end
function OFF.belt()
N("dX",me(),FLAG.belt,false)
N("dT",me(),0)
end
function OFF.indoors()N("e6",me())end
local AIMSLOW={1.0,0.5,0.3,0.15}
if not AIMSLOW[S.aimslow] then S.aimslow=1 end
local function buildPlayer()
local p=P.player
p:clear()
p:head("Leben")
switch(p,"Unsterblich","god")
p:action("Heilen",function()heal()note("Geheilt")end)
switch(p,"Schnell heilen","regen")
p:action("Rüstung auffüllen",function()fillArmour()note("Rüstung ist voll")end)
switch(p,"Rüstung immer voll","armour")
p:head("Ausdauer und Fokus")
switch(p,"Endlose Ausdauer","stamina")
switch(p,"Endloser Fokus","focus")
p:action("Fokus auffüllen",function()fillFocus()note("Fokus ist voll")end)
pick(p,"Zeitlupe beim Zielen",{"Aus","Leicht","Stark","Extrem"},"aimslow")
switch(p,"Endlos Luft unter Wasser","breath")
p:head("Bewegung")
pick(p,"Lauftempo",{"Normal","x1.15","x1.25","x1.5","x2"},"run",function(i)
if i==1 then N("e2",me(),1.0)end
end)
switch(p,"Supersprung","jump")
switch(p,"Drinnen rennen","indoors")
switch(p,"Nicht umfallen","ragdoll")
switch(p,"Fest im Sitz","belt")
p:head("Polizei")
switch(p,"Nie gesucht","never")
p:action("Sterne löschen",function()clearStars()note("Fahndung gelöscht")end)
for stars=1,5 do
p:action("Fahndung auf " .. stars ..(stars==1 and " Stern" or " Sterne"),function()
if S.never then return note("Schalte erst \"Nie gesucht\" aus")end
clearStars()
N("eP",me(),stars)
end)
end
switch(p,"Polizei ignoriert mich","police")
switch(p,"Alle ignorieren mich","ignore")
p:head("Aussehen")
switch(p,"Unsichtbar","invisible")
p:action("Sauber machen",function()cleanUp()note("Blitzsauber")end)
switch(p,"Immer sauber","clean")
end
local KITS={
{"Straßenpaket",{0x29EB8AE0,0x42A2194A,0x2E40179C,0x4969611C}},
{"Soldat",{0x29EB8AE0,0x298D4E30,0xD1882243,0xC24E18BF,0x4969611C}},
{"Scharfschütze",{0x63701876,0xF6F083A9,0x77080F3E,0x6B992EEE}},
{"Abrissbirne",{0x9C7767FE,0x7115D13A,0x29EB8AE0,0x25EAE03C}},
}
local mine=store.get("kit",{})
local collect=false
local kitPage=newPage("Eigene Ausrüstung")
local buildKit
local Gun={}
do
local LONG,HAND={},{}
for i=1,9 do
for _,w in ipairs(D.weapons[i])do table.insert(i<=2 and HAND or LONG,w[2])end
end
local function carries(w)return N("hZ",me(),w)end
local function wait_(w)
for _=1,16 do
if carries(w)then return true end
WAIT(50)
end
return carries(w)
end
local function clearRecord(w)
local inv=N("c3",me())
if not inv or inv==0 or inv==-1 then return false end
local found=false
for _=1,4 do
local guid=buffer.create(32)
if carries(w)or not N("c1",inv,0,w,0xA1212100,guid)then break end
if buffer.readu32(guid,0)==0 and buffer.readu32(guid,4)==0 and buffer.readu32(guid,8)==0 and buffer.readu32(guid,12)==0 then break end
N("i8",me(),guid,0x8F86DE4F)
found=true
WAIT(300)
end
return found
end
function Gun.fill(w)
local p=me()
local kind=N("hY",p,w)
if not kind or kind==0 then kind=N("i3",w)end
if not kind or kind==0 then return false end
local out=buffer.create(16)
local most=N("hW",p,out,w)and buffer.readi32(out,0)or 0
if most<=0 then most=9999 end
local before=N("hX",p,kind)or 0
N("i1",p,kind,most,0xE5191663)
if before<most then
WAIT(150)
if(N("hX",p,kind)or 0)<=before then N("i1",p,kind,most,0)end
end
vise.log(string.format("NEON Trainer: Munition %08X für %08X: %d von %d",kind,w,before,most))
return true
end
function Gun.give(w,inHand)
if not carries(w)then
vh.give_weapon(me(),w,0)
if not wait_(w)and clearRecord(w)then
vh.give_weapon(me(),w,0)
wait_(w)
end
if not carries(w)then
vh.give_weapon(me(),w,2)
wait_(w)
end
end
if not carries(w)then
vise.log(string.format("NEON Trainer: Waffe %08X kam nicht an",w))
return false
end
Gun.fill(w)
if inHand then N("i0",me(),w,true,0,false,false,0)end
return true
end
local function room(list,kind,class)
local want={}
for _,w in ipairs(list)do want[w]=true end
for _=1,4 do
local others,missing,kept=0,0,0
for _,w in ipairs(kind)do
if carries(w)then
if want[w] then kept+=1 else others+=1 end
elseif want[w] then
missing+=1
end
end
if others==0 or missing+kept+others<=2 or missing==0 then return end
N("i7",me(),class)
WAIT(300)
end
end
function Gun.pack(list,what)
note(what .. " kommt ...")
room(list,LONG,3)
room(list,HAND,2)
local got=0
for _,w in ipairs(list)do
Gun.give(w)
end
for _,w in ipairs(list)do
if carries(w)then
got+=1
if got==1 then N("i0",me(),w,true,0,false,false,0)end
end
end
note(string.format(got>0 and "%s: %d von %d Waffen, Munition voll" or "%s: Das Spiel gibt die Waffen gerade nicht her",what,got,#list))
end
function Gun.fillAll()
local n=0
for i=1,#D.weapons do
for _,w in ipairs(D.weapons[i])do
if carries(w[2])and Gun.fill(w[2])then n+=1 end
end
WAIT(0)
end
local full=N("i6",me())
if n==0 and not full then return note("Du trägst keine Waffe, die Munition braucht")end
note("Munition ist voll für " .. math.max(n,1)..(n>1 and " Waffen" or " Waffe"))
end
function Gun.random()
local function any(i)local g=D.weapons[i] return g[math.random(#g)][2] end
local a=math.random(3,8)
local b=(a - 3+math.random(5))% 6+3
Gun.pack({any(a),any(b),any(1),any(2),any(10),any(12)},"Zufällige Ausrüstung")
end
end
local function give(list,what)later(function()Gun.pack(list,what)end)end
function buildKit()
kitPage:clear()
kitPage:action("Ausrüstung anlegen",function()
if #mine==0 then return note("Deine Ausrüstung ist noch leer")end
local list={}
for i,w in ipairs(mine)do list[i]=w[2] end
give(list,"Eigene Ausrüstung")
end)
kitPage:toggle("Sammeln: angetippte Waffen kommen hier rein",collect,function(on)collect=on end)
kitPage:info(#mine==0 and "Noch leer. Sammeln an, dann Waffen auswählen" or "Auswählen entfernt eine Waffe:")
for i,w in ipairs(mine)do
kitPage:action(w[1],function()
table.remove(mine,i)
store.set("kit",mine)
buildKit()
end)
end
end
local function buildWeapons()
local p=P.weapons
p:clear()
switch(p,"Endlose Munition","ammo")
switch(p,"Explosive Treffer","explosive")
switch(p,"Ein Schuss genügt","onehit")
More.weapons(p)
p:action("Zufällige Ausrüstung",Gun.random)
for _,k in ipairs(KITS)do p:action("Paket: " .. k[1],function()give(k[2],k[1])end)end
p:link("Eigene Ausrüstung",kitPage)
shelf(p,D.weapons,function(sub,w)
sub:action(w[1],function()
if not collect then
return note(Gun.give(w[2],true)and w[1] .. " erhalten" or "Das Spiel gibt " .. w[1] .. " nicht her")
end
for _,old in ipairs(mine)do
if old[2]==w[2] then return note(w[1] .. " ist schon in deiner Ausrüstung")end
end
mine[#mine+1]={w[1],w[2]}
store.set("kit",mine)
buildKit()
note(w[1] .. " kommt in deine Ausrüstung")
end)
end)
buildKit()
end
local spawned={}
local lastCar
local favs=store.get("favs",{})
local favPage=newPage("Fahrzeug-Favoriten")
local function spawnCar(name)
local key,kind=vh.find_model(name)
if not key or kind~="vehicle" then return note("Kein Fahrzeug mit dem Namen " .. name)end
if S.replace and there(lastCar)then
if car()==lastCar then N("eD",me())end
vh.delete_entity(lastCar)
end
note(nice(name).. " wird geladen")
local v,made=vh.spawn_vehicle(key,ahead(0,7),facing())
if not v then return note(made and nice(name).. " steht irgendwo in der Nähe" or "Das Spiel hat " .. nice(name).. " abgelehnt")end
lastCar=v
spawned[#spawned+1]=v
if S.getIn then N("dZ",me(),v,-1)end
note(nice(name).. " steht bereit")
return v
end
local Show={far={}}
do
local bx,by=buffer.create(16),buffer.create(16)
local function circle(at,r,z)
local out={}
for i=0,24 do
local a=i*0.2618
if N("bQ",{x=at.x+math.cos(a)*r,y=at.y+math.sin(a)*r,z=z},bx,by)then
out[i+1]={buffer.readf32(bx,0),buffer.readf32(by,0)}
else
out[i+1]=false
end
end
return out
end
Show.ring=circle
function Show.holo(e,at,r,tall)
N("b3",e,math.floor(105+30*math.sin(now/260)),false)
N("bP",{x=at.x,y=at.y,z=at.z+tall},40,200,255,r*2.2,3.0)
local low=at.z -(r<1 and 0.95 or 0.4)
hud.holo={circle(at,r,low),circle(at,r,low+tall),circle(at,r,low+tall*(0.5 - 0.5*math.cos(now/700)))}
end
function Show.ghost(st,e,pos,hard)
if now -(st.checked or 0)>200 then
st.checked=now
if hard and not N("aM",e)then N("b8",e,false,false)end
N("b7",e,false,false,false)
N("aL",e,true)
N("bI",e,true)
end
N("bF",e,me(),true)
N("bF",me(),e,true)
if pos and distance(where(e),pos)>0.05 then put(e,pos)end
end
function Show.solid(e)
N("b2",e)
N("bI",e,true)
end
for _,i in ipairs({12,13,14,16,17,18})do
for _,name in ipairs(D.vehicles[i])do Show.far[name]=true end
end
local function remove(st)
local v=st.v
st.v,st.on,st.pos=nil,nil,nil
if v then vh.delete_entity(v)end
end
local lot={
rest=300,miss="Dieses Fahrzeug konnte das Spiel nicht laden.",none="Das geht gerade nicht.",
hint="Nur ein Hologramm. Enter macht daraus dein Fahrzeug.",kept="Steht bereit. Enter holt noch eins.",
snap=function()return alive(me())and{me=me()}or nil end,
valid=function(st)return me()==st.me and(not st.at or distance(where(st.me),st.at)<45)end,
back=remove,
}
local function place(name)
local p,dir,far=where(me()),facing(),Show.far[name] and 15 or 7
if car()then far+=4 else dir=N("a8",2).z end
local at={x=p.x - math.sin(dir)*far,y=p.y+math.cos(dir)*far,z=p.z}
if there(lastCar)and car()~=lastCar and not S.replace and distance(where(lastCar),at)<6 then
at.x+=math.cos(dir)*5
at.y+=math.sin(dir)*5
end
return at,dir
end
local function try(st,item)
remove(st)
local v_=car()
if v_ and N("aV",v_)>4 then
item.tip="Halte an, dann siehst du die Vorschau. Enter geht auch so."
return true
end
local key,kind=vh.find_model(item.model)
if not key or kind~="vehicle" then return false end
local function stale()
local p=menu.open and current()
return not p or p.items[p.at]~=item
end
st.at,st.dir=place(item.model)
local v=vh.spawn_vehicle(key,st.at,st.dir,stale)
if not v then return stale()end
st.v,st.on=v,item
N("gB",v,true,0,true)
N("aL",v,true)
N("bE",v,true)
N("g5",v,false)
N("b8",v,false,false)
N("b7",v,false,false,false)
st.pos,st.checked=where(v),now
N("fY",v,2)
N("b3",v,120,false)
if item.dress and not stale()then
WAIT(150)
st.seed=math.random(1,2 ^ 30)
math.randomseed(st.seed)
item.dress(v)
math.randomseed(math.floor(vise.time.clock()*1000)% 2 ^ 30)
end
return true
end
local function keepCar(st,item)
local key,kind=vh.find_model(item.model)
if not key or kind~="vehicle" then return false end
local at,dir=st.pos or st.at,st.dir
if not at or not st.v then at,dir=place(item.model)end
local v=vh.spawn_vehicle(key,at,dir)
if not v then
note("Das Spiel hat " .. nice(item.model).. " abgelehnt")
return false
end
remove(st)
if S.replace and there(lastCar)then
if car()==lastCar then N("eD",me())end
vh.delete_entity(lastCar)
end
lastCar=v
spawned[#spawned+1]=v
if item.dress then
WAIT(150)
math.randomseed(st.seed or 1)
item.dress(v)
end
if S.getIn then N("dZ",me(),v,-1)end
note(item.label .. " steht bereit")
return true
end
function Show.row(page,label,model,dress)
push(page,{kind="action",label=label,model=model,dress=dress,lot=lot,try=try,keep=keepCar})
end
function Show.frame()
local st=Live.state
hud.holo=nil
if not st then return end
if Live.lot==lot and st.on and not there(st.v)and(st.again or 0)<6 then
st.again=(st.again or 0)+1
st.v,st.on,Live.item=nil,nil,nil
elseif Live.lot==lot and st.on and there(st.v)then
Show.ghost(st,st.v,st.pos,true)
N("bC",st.v,st.dir+0.9+now/2500 % 6.2832)
local big_=Show.far[st.on.model]
Show.holo(st.v,st.at,big_ and 7 or 3.2,big_ and 4 or 1.9)
elseif Live.lot==Show.people and st.on and there(st.ped)then
st.pos=st.pos or where(st.ped)
Show.ghost(st,st.ped,st.pos)
Show.holo(st.ped,st.at,0.75,1.95)
end
end
end
local function buildFavs()
favPage:clear()
favPage:action("Aktuelles Fahrzeug merken",inCar(function(v)
local name=vh.model_name(vh.model_key(v))
if not name then return note("Dieses Modell steht in keiner Liste")end
for _,f in ipairs(favs)do
if f==name then return note("Schon gemerkt")end
end
favs[#favs+1]=name
store.set("favs",favs)
buildFavs()
note(nice(name).. " gemerkt")
end))
if #favs>0 then
favPage:action("Letzten Favoriten entfernen",function()
table.remove(favs)
store.set("favs",favs)
buildFavs()
end)
end
for _,name in ipairs(favs)do Show.row(favPage,nice(name),name)end
end
local function buildCars()
local p=P.cars
p:clear()
switch(p,"Direkt einsteigen","getIn")
switch(p,"Vorheriges Fahrzeug löschen","replace")
p:action("Name eintippen",function()
askText("Fahrzeugname","",function(text)spawnCar(text:lower())end)
end)
p:action("Zufälliges Fahrzeug",function()
local g=D.vehicles[math.random(1,10)]
spawnCar(g[math.random(#g)])
end)
More.links(p)
p:link("Favoriten",favPage)
shelf(p,D.vehicles,function(sub,name)Show.row(sub,nice(name),name)end)
buildFavs()
end
local function fix(v)
N("g2",v)
for tyre=0,7 do N("gE",v,tyre)end
N("g1",v,1.0)
N("fT",v,1.0)
N("fX",v,0.0)
end
local function buildMyCar()
local p=P.mycar
p:clear()
switch(p,"Unzerstörbar","carGod")
switch(p,"Immer repariert","carFix")
pick(p,"Motorleistung",{"Normal","+2","+5","+10","+20"},"power",function(i)
local v=car()
if i==1 and v then N("fV",v,0.0)end
end)
p:action("Reparieren und waschen",inCar(function(v)fix(v)note("Repariert")end))
p:action("Aufrichten",inCar(function(v)
local r=N("aU",v,2)
N("bG",v,{x=0,y=0,z=r.z},2,true)
end))
p:action("Turboschub",inCar(function(v)
N("g3",v,N("aV",v)+20.0,false)
end))
p:action("Vollbremsung",inCar(function(v)N("g3",v,0.0,false)end))
p:action("Letztes Spawn-Fahrzeug herholen",function()
if not there(lastCar)then return note("Kein gespawntes Fahrzeug da")end
if car()==lastCar then return note("Du sitzt schon drin")end
put(lastCar,ahead(0,6))
end)
More.car(p)
end
local Tune=(function()
local function add(v,part)N("gG",v,part,false)end
local function take(v,part)N("gP",v,part)end
local function inSlot(v,slot)
local part=N("gK",v,slot)
if not part or part==0 or part==0xFFFFFFFF then return nil end
return part
end
local function slotOf(part)
local slot=N("gL",part)
if not slot or slot==0 or slot==part or slot==0xFFFFFFFF then return nil end
return slot
end
local SLOT={}
for i,s in ipairs(T.slots)do SLOT[s[1]]={group=s[2],title=s[3],at=i}end
local GROUPS={"Leistung","Karosserie","Räder und Reifen","Folierung und Aufkleber","Licht","Fenster und Innenraum",
"Polizei und Alarm","Kennzeichen"}
local shop={car=nil,slots={}}
local changed={}
local function book(v)
if not changed[v] then changed[v]={old={},new={}}end
return changed[v]
end
local function fit(v,slot,part,trust)
local now_=inSlot(v,slot)
if now_==part then return true end
local b=book(v)
if b.old[slot]==nil then b.old[slot]=now_ or false end
if now_ then take(v,now_)end
add(v,part)
if not trust then
for _=1,8 do
WAIT(60)
if inSlot(v,slot)==part or N("gN",v,part)then
b.new[slot]=part
return true
end
end
if now_ then add(v,now_)end
return false
end
b.new[slot]=part
return true
end
local function strip(v,slot)
local now_=inSlot(v,slot)
if not now_ then return false end
local b=book(v)
if b.old[slot]==nil then b.old[slot]=now_ end
take(v,now_)
b.new[slot]=nil
return true
end
local function swap(st,part)
if st.cur==part then return end
if st.cur then take(st.v,st.cur)end
if part then add(st.v,part)end
st.cur=part
end
local lots={}
local function lotOf(slot)
if not lots[slot] then
lots[slot]={
rest=140,miss="Passt bei diesem Fahrzeug nicht.",none="Setz dich zuerst in das Fahrzeug.",
snap=function(item)
local v=car()
if not v or item.only and item.only~=v then return nil end
local old=inSlot(v,slot)or changed[v] and changed[v].new[slot] or nil
return{v=v,slot=slot,old=old,cur=old}
end,
valid=function(st)return there(st.v)and car()==st.v end,
back=function(st)if there(st.v)then swap(st,st.old)end end,
}
end
return lots[slot]
end
local function tryPart(st,item)
swap(st,item.part)
if item.trust or not item.part then return true end
for _=1,6 do
WAIT(50)
if not there(st.v)then return false end
if inSlot(st.v,st.slot)==item.part or N("gN",st.v,item.part)then return true end
end
swap(st,st.old)
return false
end
local function keepPart(st,item)
if not tryPart(st,item)then
note(item.label .. " passt hier nicht")
return false
end
local b=book(st.v)
if b.old[st.slot]==nil then b.old[st.slot]=st.old or false end
b.new[st.slot]=item.part
for _,other in ipairs(current().items)do
if other.lot==item.lot then other.mark=item.part~=nil and other.part==item.part end
end
note(item.say or item.label .. " eingebaut")
return true
end
local function shopRow(page,label,slot,part,more)
local item={kind="action",label=label,part=part,lot=lotOf(slot),try=tryPart,keep=keepPart}
if more then for k,x in pairs(more)do item[k]=x end end
push(page,item)
end
local function partName(part,slot,i)
return partNames[part % 704969] or string.format("%s %d",SLOT[slot] and SLOT[slot].title or "Teil",i)
end
local kitCache={}
local crashed=store.get("reading",nil)~=nil
if crashed then
vise.log("NEON Trainer: letztes Einlesen der Teile brach ab bei " .. tostring(store.get("reading")))
store.set("reading",nil)
end
local quick={}
local function byName(list)
local key={}
for _,part in ipairs(list)do
key[part]=string.gsub(partNames[part % 704969] or "~","%d+",function(d)return string.rep("0",4 - #d).. d end)
end
table.sort(list,function(a,b)return key[a]==key[b] and a<b or key[a]<key[b] end)
end
local function quickShop(v)
local model=vh.model_name(vh.model_key(v))
if not model or not vise.exports.has("neon.teile")then return false end
if not quick[model] then
local packed=vise.exports.call("neon.teile",model)
if not packed then return false end
local slots,total={},0
WAIT(0)
for i=1,#packed,5 do
local part=num(packed,i,5)
local slot=slotOf(part)
if slot and SLOT[slot] then
slots[slot]=slots[slot] or{}
table.insert(slots[slot],part)
total+=1
end
if i % 250==246 then WAIT(0)end
end
WAIT(0)
for _,list in pairs(slots)do byName(list)end
WAIT(0)
quick[model]=slots
vise.log(string.format("NEON Trainer: %s aus der Teileliste, %d von %d Teilen",model,total,#packed//5))
end
shop={car=v,slots=quick[model]}
return next(shop.slots)~=nil
end
local function readShop(v)
shop={car=v,slots={}}
local model=vh.model_name(vh.model_key(v))or "?"
local kit=N("hB",v)
if not kit or kit==0 then
vise.log("NEON Trainer: " .. model .. " hat keine Teileliste")
return
end
if kitCache[kit] then
shop.slots=kitCache[kit]
return
end
store.set("reading",string.format("%s %08X",model,kit))
vise.log(string.format("NEON Trainer: lese Teile von %s, Liste %08X",model,kit))
note("Lese die Teile ein, das dauert ein paar Sekunden ...")
WAIT(400)
local spent,lame=0,0
local function calmly(f,...)
if spent>0.002 then
WAIT(0)
spent=0
end
local from=vise.time.clock()
local answer=f(...)
local took=vise.time.clock()- from
spent+=math.max(took,0.00005)
if took>0.12 then lame+=1 end
return answer
end
local slots,seen,asked,parts={},{},0,0
local groups=math.min(calmly(N,"hA",kit)or 0,400)
vise.log("NEON Trainer: " .. groups .. " Gruppen")
for g=0,groups - 1 do
if lame>=3 then break end
for i=0,math.min(calmly(N,"hC",kit,g)or 0,2000)- 1 do
if lame>=3 then break end
local part=calmly(N,"hD",kit,g,i)
if part and part~=0 and not seen[part] then
seen[part]=true
local slot=calmly(slotOf,part)
if slot and SLOT[slot] then
slots[slot]=slots[slot] or{}
table.insert(slots[slot],part)
parts+=1
end
end
asked+=1
if asked % 100==0 then vise.log("NEON Trainer: " .. asked .. " Teile gelesen")end
end
end
store.set("reading",nil)
crashed=false
if lame>=3 then note("Einlesen abgebrochen, es bremst dein Spiel zu stark")end
if quick[model] then
for slot,list in pairs(quick[model])do
slots[slot]=slots[slot] or{}
for _,part in ipairs(list)do
if not seen[part] then table.insert(slots[slot],part)end
end
end
end
for _,list in pairs(slots)do byName(list)end
if parts>0 then kitCache[kit]=slots end
shop.slots=slots
vise.log(string.format("NEON Trainer: Tuning %s fertig, %d gelesen, %d passende Teile",model,asked,parts))
end
local tunePage=newPage("Tuning")
local groupPages={}
for i,title in ipairs(GROUPS)do groupPages[i]=newPage(title)end
local partsPage=newPage("Teile")
local shopping
local function showParts(slot)
local v=shop.car
local list=shop.slots[slot] or{}
local at=shopping==slot and partsPage.at or 1
shopping=slot
partsPage.title=SLOT[slot].title
partsPage:clear()
partsPage.at=at
local now_=inSlot(v,slot)
shopRow(partsPage,"Ausbauen",slot,nil,{only=v,say=SLOT[slot].title .. " ausgebaut"})
local count={}
for i,part in ipairs(list)do
local label=partName(part,slot,i)
count[label]=(count[label] or 0)+1
if count[label]>1 then label ..=" (" .. count[label] .. ")" end
shopRow(partsPage,label,slot,part,{only=v,mark=part==now_})
end
end
local function fillGroups()
local count={}
for i=1,#GROUPS do
groupPages[i]:clear()
count[i]=0
end
for _,s in ipairs(T.slots)do
local list=shop.slots[s[1]]
if list then
count[s[2]]+=#list
groupPages[s[2]]:action(string.format("%s (%d)",s[3],#list),function()
if car()~=shop.car then return note("Steig wieder in dieses Fahrzeug")end
showParts(s[1])
table.insert(menu.stack,partsPage)
end)
groupPages[s[2]].items[#groupPages[s[2]].items].arrow=true
end
end
for i=1,#GROUPS do
if count[i]==0 then groupPages[i]:info("Für dieses Fahrzeug gibt es hier nichts")end
end
return count
end
local PAINT_SLOT={0x6111A819,0x0EE0D415,0xAF7C31EC,0x6B7CD98D,0xFCC27E2B}
local PAINT_NAME={"Hauptfarbe","Zweitfarbe","Farbe 3","Farbe 4","Farbe 5"}
local RIMS,TINT,NEON=0x5FBD8E4D,0x8FA5BFC6,0xE709E2D2
local SHADES={"Schwarz und Grau","Weiß und Silber","Rot","Orange und Braun","Gelb und Gold","Grün","Türkis","Blau",
"Lila und Pink"}
local function shade(r,g,b)
local hi,lo=math.max(r,g,b),math.min(r,g,b)
if hi - lo<26 or(hi - lo)/math.max(hi,1)<0.14 then return hi<150 and 1 or 2 end
local h
if hi==r then h=((g - b)/(hi - lo))% 6 elseif hi==g then h=(b - r)/(hi - lo)+2 else h=(r - g)/(hi - lo)+4 end
h*=60
if h<14 or h>=345 then return 3 elseif h<40 then return 4 elseif h<68 then return 5 elseif h<160 then return 6
elseif h<195 then return 7 elseif h<255 then return 8 end
return 9
end
local colours={}
local function anyCar(f)
return function()
local v=car()
if not v then return note("Setz dich zuerst in ein Fahrzeug")end
f(v)
end
end
local paintHome=newPage("Lack")
local paintPages={}
local function randomPaint(v,n)
local all={}
for _,list in ipairs(colours[n])do
for _,c in ipairs(list)do all[#all+1]=c[1] end
end
fit(v,PAINT_SLOT[n],all[math.random(#all)],true)
end
local function buildPaint()
if not vise.exports.has("neon.lack")then return paintHome:info("neon-waffen.luau fehlt oder ist zu alt")end
T.paint=string.split(vise.exports.call("neon.lack"),"\n")
for r in string.gmatch(vise.exports.call("neon.renn"),"[^\n]+")do table.insert(T.race,string.split(r,"\t"))end
for n,packed in ipairs(T.paint)do
colours[n]={}
for i=1,#SHADES do colours[n][i]={}end
for i=1,#packed,9 do
local part,rgb=num(packed,i,5),num(packed,i+5,4)
local r,g,b=rgb//65536,rgb//256 % 256,rgb % 256
table.insert(colours[n][shade(r,g,b)],{part,r,g,b})
end
local page=newPage(PAINT_NAME[n])
paintPages[n]=page
paintHome:link(PAINT_NAME[n],page)
for i,list in ipairs(colours[n])do
if #list>0 then
table.sort(list,function(a,b)return a[2]+a[3]+a[4]<b[2]+b[3]+b[4] end)
local sub=newPage(PAINT_NAME[n] .. ": " .. SHADES[i])
page:link(string.format("%s (%d)",SHADES[i],#list),sub)
for k,c in ipairs(list)do
shopRow(sub,string.format("%s %d",SHADES[i],k),PAINT_SLOT[n],c[1],
{trust=true,say=PAINT_NAME[n] .. " geändert",swatch={c[2]/255,c[3]/255,c[4]/255}})
end
end
end
end
T.paint=nil
paintHome:action("Zufällige Farben",anyCar(function(v)
randomPaint(v,1)
randomPaint(v,2)
note("Neue Farben")
end))
paintHome:info("Was Farbe 3 bis 5 einfärbt, hängt vom Fahrzeug ab")
end
local rimPage=newPage("Felgen")
local function buildRims()
local list={}
for i=1,#T.rims,5 do list[#list+1]=num(T.rims,i,5)end
rimPage:clear()
rimPage:action("Zufällige Felgen",anyCar(function(v)
for _=1,6 do
if fit(v,RIMS,list[math.random(#list)])then return note("Neue Felgen")end
end
note("Keine passenden Felgen gefunden")
end))
rimPage:action("Zurück zu den alten Felgen",anyCar(function(v)
local old=changed[v] and changed[v].old[RIMS]
if old==nil then return note("Die Felgen sind noch original")end
strip(v,RIMS)
if old then add(v,old)end
note("Alte Felgen montiert")
end))
for from=1,#list,30 do
local to=math.min(from+29,#list)
local first,last=partName(list[from],RIMS,from),partName(list[to],RIMS,to)
local sub=newPage("Felgen " .. from .. " bis " .. to)
rimPage:link(string.format("%.19s - %.19s",first,last),sub)
for i=from,to do
shopRow(sub,partName(list[i],RIMS,i),RIMS,list[i])
end
end
end
local tintPage,neonPage,basePage=newPage("Scheibentönung"),newPage("Neonlicht"),newPage("Motor, Bremsen, Fahrwerk")
for _,one in ipairs({{tintPage,T.tint,TINT,"Tönung"},{neonPage,T.neon,NEON,"Neon"}})do
local page,list,slot,what=one[1],one[2],one[3],one[4]
shopRow(page,what .. " entfernen",slot,nil,{say=what .. " entfernt"})
for _,c in ipairs(list)do shopRow(page,c[2],slot,c[1],{trust=true,say=what .. ": " .. c[2]})end
end
local function buildBase()
basePage:clear()
basePage:info("Alle Teile des Spiels. Nicht jedes passt überall")
for _,p in ipairs(T.perf)do
local sub=newPage(p[1] .. ": alle Teile")
basePage:link(string.format("%s (%d)",p[1],#p[3]//5),sub)
local count={}
for i=1,#p[3],5 do
local part=num(p[3],i,5)
local label=partNames[part % 704969] or p[1] .. " " ..(i//5+1)
count[label]=(count[label] or 0)+1
if count[label]>1 then label ..=" (" .. count[label] .. ")" end
sub:action(label,anyCar(function(v)
note(fit(v,p[2],part)and label .. " eingebaut" or label .. " passt hier nicht")
end))
end
end
end
local LEAVE={[0xCF237743]=true,[0x473253EA]=true,[0x8A4A3454]=true,[0x46E7A30F]=true}
local PLAIN={[0x1324C9DA]=true,[0x3A25339A]=true,[0x03BC4FB4]=true,[0xE6DE018F]=true,[0xFB1F80FF]=true,
[0x76694229]=true,[0xC496B855]=true,[0x9C0E774C]=true}
local function best(list,slot)
local top,most=PLAIN[slot] and list[#list] or nil,-1
for _,part in ipairs(list)do
local n=tonumber(string.match(partNames[part % 704969] or "","[SL][te][av][ge][el] (%d+)")or "")
if n and n>most then top,most=part,n end
if not top and string.find(partNames[part % 704969] or "","Upgrade",1,true)then top=part end
end
return top
end
local function ready(v)
if shop.car~=v then
if not quickShop(v)then readShop(v)end
fillGroups()
end
return next(shop.slots)~=nil
end
local function fullUpgrade(v)
if not ready(v)then return note("Das Spiel nennt für dieses Fahrzeug keine Teile")end
note("Baue die besten Teile ein ...")
local tried,on=0,0
for slot,list in pairs(shop.slots)do
if SLOT[slot].group==1 and not LEAVE[slot] then
local part=best(list,slot)
if part then
tried+=1
if fit(v,slot,part)then on+=1 end
end
end
end
note(string.format("Voll-Upgrade: %d von %d Teilen eingebaut",on,tried))
end
local LOOKS={0x659DA09B,0xB55E9119,0xE7A4B1F5,0x8D48FD33,0xA0E3AB7F,0x8CB81681,0xEF9F3DC2,0xBC96A7E5,0x80116E55,0x805D8F10}
local ownParts={}
local function pick(v,slot,named)
local model=vh.model_name(vh.model_key(v))or "?"
local own=ownParts[model]
if not own then
own={}
ownParts[model]=own
local text=vise.exports.has("neon.eigen")and vise.exports.call("neon.eigen",model)or "\n"
for rank,packed in ipairs(string.split(text,"\n"))do
for i=1,#packed,5 do
own[num(packed,i,5)]=rank
if i % 1000==996 then WAIT(0)end
end
end
end
local now_=inSlot(v,slot)
for rank=1,named and 1 or 2 do
local list={}
for _,part in ipairs(shop.slots[slot] or{})do
if own[part]==rank and part~=now_ then list[#list+1]=part end
end
if #list>0 then return list[math.random(#list)] end
end
return nil
end
local BODY={0x659DA09B,0xE7A4B1F5,0x8D48FD33,0xA0E3AB7F,0x8CB81681,0xEF9F3DC2,0xF6A0EA1C,0x80116E55}
local function rebuild(v)
if not ready(v)then return note("Das Spiel nennt für dieses Fahrzeug keine Teile")end
note("Baue passende Anbauteile ein ...")
local on=0
for _,slot in ipairs(BODY)do
local part=pick(v,slot,true)
if part and fit(v,slot,part)then on+=1 end
end
note(on==0 and "Für dieses Modell hat das Spiel keine eigenen Anbauteile"
or on==1 and "Umbau fertig: 1 passendes Teil" or "Umbau fertig: " .. on .. " passende Teile")
end
local function randomLook(v)
local some=ready(v)
note("Würfle einen neuen Look ...")
if some then
for _,slot in ipairs(LOOKS)do
local part=pick(v,slot)
if part then fit(v,slot,part)end
end
end
randomPaint(v,1)
randomPaint(v,2)
fit(v,TINT,T.tint[math.random(12)][1],true)
for _=1,4 do
if fit(v,RIMS,num(T.rims,math.random(#T.rims//5)*5 - 4,5))then break end
end
note("Neuer Look fertig")
end
local function backToOld(v)
local b=changed[v]
if not b or next(b.old)==nil then return note("An diesem Fahrzeug ist nichts verändert")end
for slot,old in pairs(b.old)do
if b.new[slot] then take(v,b.new[slot])end
local now_=inSlot(v,slot)
if now_ and now_~=old then take(v,now_)end
if old then add(v,old)end
end
changed[v]=nil
WAIT(200)
note("Alte Teile sind wieder drin")
end
local function kitsOf(model)
local text=vise.exports.has("neon.versionen")and vise.exports.call("neon.versionen",model)
if not text then return nil end
local kits={}
for name,ids in string.gmatch(text,"([^\t\n]*)\t([^\n]*)")do table.insert(kits,{name,ids})end
return kits
end
local kitPage2=newPage("Werksausführungen")
kitPage2.enter=function()
kitPage2:clear()
local v=car()
if not v then return kitPage2:info("Setz dich zuerst in ein Fahrzeug")end
local kits=kitsOf(vh.model_name(vh.model_key(v))or "")
if not kits then return kitPage2:info("Für dieses Modell sind keine bekannt")end
kitPage2:info("Ändert das ganze Fahrzeug: Teile, Farbe, Design")
for _,k in ipairs(kits)do
for i=1,#k[2],5 do
local preset,label=num(k[2],i,5),k[1] .. " " ..(i//5+1)
kitPage2:action(label,function()
if car()~=v then return note("Steig wieder in dieses Fahrzeug")end
N("gH",v,preset)
changed[v]=nil
shop.car=nil
note(label)
end)
end
end
end
local handling=newPage("Fahrverhalten")
local tuned,base=nil,{}
local function physics(v,field,value)return N("hM",v,vise.joaat(field),value)end
local function stock(v,field)
if base[field]==nil then
local ok,value=N2("h9",v,vise.joaat(field))
base[field]=ok and value or false
end
return base[field]
end
local WHEEL={"fSuspensionHeightFL","fSuspensionHeightFR","fSuspensionHeightLR","fSuspensionHeightRR"}
local picked={}
local function buildHandling()
handling:clear()
local function row(label,key,names,normal,f)
handling:choice(label,names,picked[key] or normal,function(i)
later(function()
local v=car()
if not v or v~=tuned then return note("Setz dich in das Fahrzeug und öffne die Seite neu")end
picked[key]=i
if f(v,i)==false then note(label .. " lässt sich hier nicht ändern")end
end)
end)
end
local TOP={-50,-25,0,10,25,50,75,100}
row("Höchsttempo","top",{"-50%","-25%","Normal","+10%","+25%","+50%","+75%","+100%"},3,
function(v,i)return physics(v,"fTopSpeedModifierPct",TOP[i])end)
local GRIP={0.6,0.8,1,1.25,1.5,2,3}
row("Anpressdruck","grip",{"Sehr leicht","Leicht","Normal","+25%","+50%","Doppelt","Dreifach"},3,function(v,i)
local g=stock(v,"fGravity")
return g and g~=0 and physics(v,"fGravity",g*GRIP[i])
end)
local HEIGHT={-0.12,-0.09,-0.06,-0.03,0,0.05,0.1,0.2,0.3}
local HEIGHT_NAME={"-12 cm","-9 cm","-6 cm","-3 cm","Normal","+5 cm","+10 cm","+20 cm","+30 cm"}
local function lift(from)
return function(v,i)
local ok=false
for w=from,from+1 do
local h=stock(v,WHEEL[w])
if h then ok=physics(v,WHEEL[w],math.clamp(h+HEIGHT[i],-1,1))end
end
return ok
end
end
row("Höhe vorne","front",HEIGHT_NAME,5,lift(1))
row("Höhe hinten","rear",HEIGHT_NAME,5,lift(3))
local BEND={0,0.5,1,2,5}
row("Blechschäden","bend",{"Keine","Wenig","Normal","Stark","Extrem"},3,
function(v,i)return physics(v,"fDeformationScale",BEND[i])end)
row("Rutschig (Driften)","drift",{"Aus","An"},1,function(v,i)N("gC",v,i==2)end)
handling:action("Alles auf Werkswerte",anyCar(function(v)
N("hK",v)
N("gC",v,false)
picked={}
buildHandling()
note("Fahrverhalten zurückgesetzt")
end))
handling:info("Mehr Kraft: Mein Fahrzeug > Motorleistung")
end
handling.enter=function()
local v=car()
if v~=tuned then tuned,base,picked=v,{},{}end
buildHandling()
end
local extraPage=newPage("Nitro, Dach, Türen, Licht")
local BOOST,NITRO=0xCF237743,0x587B20F4
local function buildExtras()
local p=extraPage
p:clear()
p:action("Nitro einbauen",anyCar(function(v)
local ok=fit(v,BOOST,NITRO)
if not ok then N("gO",v,100.0)end
N("gR",v,1.0)
note((ok or N("gM",v))and "Nitro ist drin" or "Nitro geht bei diesem Fahrzeug nicht")
end))
switch(p,"Nitro immer voll","nitro")
switch(p,"Kugelsichere Reifen","tyres")
switch(p,"Unzerstörbare Lampen","lamps")
switch(p,"Räder fallen nie ab","wheels")
p:action("Dach öffnen",anyCar(function(v)
if not N("fM",v,false)then return note("Das ist kein Cabrio")end
N("fN",v,false)
end))
p:action("Dach schließen",anyCar(function(v)
if not N("fM",v,false)then return note("Das ist kein Cabrio")end
N("fO",v,false)
end))
for i,name in ipairs({"Tür vorne links","Tür vorne rechts","Tür hinten links","Tür hinten rechts","Motorhaube","Kofferraum"})do
p:action(name .. " öffnen",anyCar(function(v)
if not N("gJ",v,i - 1)then return note("Gibt es hier nicht")end
N("g0",v,i - 1,false,false)
end))
end
p:action("Alles schließen",anyCar(function(v)N("fZ",v,false)end))
p:choice("Warnblinker",{"Aus","An"},1,function(i)local v=car()if v then N("gS",v,i==2)end end)
p:choice("Fernlicht",{"Aus","An"},1,function(i)local v=car()if v then N("g4",v,i==2)end end)
p:choice("Innenlicht",{"Aus","An"},1,function(i)local v=car()if v then N("g9",v,i==2)end end)
p:choice("Schlamm",{"Sauber","Etwas","Viel","Komplett"},1,function(i)
local v=car()
if v then N("gQ",v,(i - 1)/3)end
end)
end
buildExtras()
local function keepExtras(v)
if S.nitro then
if not N("gM",v)then N("gO",v,100.0)end
N("gR",v,1.0)
end
if S.tyres then
for i=0,7 do N("gW",v,i,true)end
end
if S.lamps then N("g7",v,true)end
if S.wheels then N("gF",v,false)end
end
function OFF.tyres()
local v=car()
if v then for i=0,7 do N("gW",v,i,false)end end
end
function OFF.lamps()local v=car()if v then N("g7",v,false)end end
function OFF.wheels()local v=car()if v then N("gF",v,true)end end
local tunes=store.get("tunes",{})
local tunesPage=newPage("Gespeicherte Tunings")
local EXTRA_SLOTS={PAINT_SLOT[1],PAINT_SLOT[2],PAINT_SLOT[3],PAINT_SLOT[4],PAINT_SLOT[5],RIMS,TINT,NEON}
local function buildTunes()
tunesPage:clear()
tunesPage:action("Dieses Tuning speichern",anyCar(function(v)
if #tunes>=15 then return note("Mehr als 15 passen nicht, lösche erst eins")end
local parts,new={},changed[v] and changed[v].new or{}
for _,s in ipairs(T.slots)do
local part=new[s[1]] or inSlot(v,s[1])
if part then table.insert(parts,s[1])table.insert(parts,part)end
end
for _,slot in ipairs(EXTRA_SLOTS)do
local part=new[slot] or inSlot(v,slot)
if part then table.insert(parts,slot)table.insert(parts,part)end
end
local model=vh.model_name(vh.model_key(v))or "?"
askText("Name des Tunings","",function(text)
table.insert(tunes,{name=text,model=model,parts=parts})
store.set("tunes",tunes)
buildTunes()
note(text .. " gespeichert")
end)
end))
if #tunes>0 then
tunesPage:action("Letztes Tuning löschen",function()
table.remove(tunes)
store.set("tunes",tunes)
buildTunes()
end)
end
for _,t in ipairs(tunes)do
tunesPage:action(t.name .. " (" .. nice(t.model).. ")",anyCar(function(v)
if vh.model_name(vh.model_key(v))~=t.model then return note("Dieses Tuning gehört zum Modell " .. nice(t.model))end
note("Baue " .. t.name .. " ein ...")
local always={[RIMS]=false}
for _,slot in ipairs(EXTRA_SLOTS)do always[slot]=slot~=RIMS end
for i=1,#t.parts,2 do fit(v,t.parts[i],t.parts[i+1],always[t.parts[i]])end
note(t.name .. " ist eingebaut")
end))
end
end
buildTunes()
local racePage,specialPage,versionPage=newPage("Rennwagen"),newPage("Polizei, Taxi, Sonderversionen"),newPage("Alle Werksversionen")
local function spawnAs(name,label,dress)
local v=spawnCar(name)
if not v then return end
WAIT(300)
dress(v)
note(label .. " ist fertig")
end
local function put(v,part)
local slot=slotOf(part)
if slot then fit(v,slot,part,true)end
end
local function raceDress(v,look,extras)
local bySlot={}
for i=1,#extras,5 do
local part=num(extras,i,5)
local slot=slotOf(part)
if slot and(not bySlot[slot] or math.random(2)==1)then bySlot[slot]=part end
end
for slot,part in pairs(bySlot)do
fit(v,slot,part,true)
WAIT(0)
end
put(v,look)
end
racePage:action("Zufälliger Rennwagen",function()
local r=T.race[math.random(#T.race)]
local look=num(r[2],math.random(#r[2]//5)*5 - 4,5)
spawnAs(r[1],nice(r[1]),function(v)raceDress(v,look,r[3])end)
end)
local function buildRaces()
for _,r in ipairs(T.race)do
local sub=newPage("Rennwagen: " .. nice(r[1]))
racePage:link(string.format("%s (%d)",nice(r[1]),#r[2]//5),sub)
for i=1,#r[2],5 do
local look=num(r[2],i,5)
local label=partNames[look % 704969] or "Renn-Lackierung " ..(i//5+1)
Show.row(sub,label,r[1],function(v)raceDress(v,look,r[3])end)
end
end
end
local function preset(v,id)
N("gH",v,id)
changed[v]=nil
shop.car=nil
end
for _,s in ipairs(T.special)do
Show.row(specialPage,s[1],s[2],function(v)preset(v,num(s[3],math.random(#s[3]//5)*5 - 4,5))end)
end
local function buildVersions()
if not vise.exports.has("neon.versionen")then return versionPage:info("neon-teile.luau fehlt oder ist zu alt")end
local count={}
for name,n in string.gmatch(vise.exports.call("neon.versionen"),"([^,=]+)=(%d+)")do count[name]=n end
for _,g in ipairs(D.vehicles)do
local groupPage
for _,name in ipairs(g)do
if count[name] then
if not groupPage then
groupPage=newPage("Versionen: " .. g.title)
versionPage:link(g.title,groupPage)
end
local sub=newPage("Versionen: " .. nice(name))
groupPage:link(string.format("%s (%s)",nice(name),count[name]),sub)
sub.enter=function()
if #sub.items>0 then return end
for _,k in ipairs(kitsOf(name)or{})do
for i=1,#k[2],5 do
local id,label=num(k[2],i,5),k[1] .. " " ..(i//5+1)
Show.row(sub,label,name,function(v)preset(v,id)end)
end
end
end
end
end
end
end
local function otherCar()
local e=aimedAt()
if e and N("b0",e)then return e end
local at=where(me())
e=N("hH",1,at.x,at.y,at.z,60.0,car()or lastCar)
return there(e)and e or nil
end
local function partsOf(v)
local parts={}
local function look(slot)
local part=inSlot(v,slot)
if part then
table.insert(parts,slot)
table.insert(parts,part)
end
end
for _,s in ipairs(T.slots)do look(s[1])end
for _,slot in ipairs(EXTRA_SLOTS)do look(slot)end
return parts
end
local function dressLike(v,parts)
for i=1,#parts,2 do
if inSlot(v,parts[i])~=parts[i+1] then
fit(v,parts[i],parts[i+1],true)
WAIT(0)
end
end
end
local garagePage=newPage("Meine Garage")
garagePage.enter=function()
garagePage:clear()
garagePage:info(#tunes==0 and "Noch leer. Merk dir ein Auto oder speichere ein Tuning" or "Spawnt das Auto mit allen Teilen")
for _,t in ipairs(tunes)do
Show.row(garagePage,t.name .. " (" .. nice(t.model).. ")",t.model,function(v)dressLike(v,t.parts)end)
end
end
local function copyCar(keep_)
return function()
local v=otherCar()
if not v then return note("Kein Auto in der Nähe")end
local model=vh.model_name(vh.model_key(v))
if not model then return note("Dieses Modell steht in keiner Liste")end
local parts=partsOf(v)
if not keep_ then return spawnAs(model,"Kopie von " .. nice(model),function(new)dressLike(new,parts)end)end
if #tunes>=15 then return note("Die Garage ist voll (15), lösche erst ein Tuning")end
table.insert(tunes,{name=nice(model).. " " ..(#tunes+1),model=model,parts=parts})
store.set("tunes",tunes)
buildTunes()
note(nice(model).. " steht jetzt in deiner Garage")
end
end
local function spawnLinks(p)
p:action("Auto in der Nähe merken",copyCar(true))
p:action("Auto in der Nähe kopieren",copyCar(false))
p:link("Meine Garage",garagePage)
p:link("Rennwagen",racePage)
p:link("Polizei, Taxi, Sonderversionen",specialPage)
p:link("Alle Werksversionen",versionPage)
end
local SLOWLY="Noch mehr Teile suchen (langsam)"
local buildTuning
function buildTuning(count)
local p=tunePage
p:clear()
p:action("Voll-Upgrade: beste Leistung",anyCar(fullUpgrade))
p:action("Umbau: passende Anbauteile",anyCar(rebuild))
p:action("Zufälliger Look",anyCar(randomLook))
p:action("Alte Teile zurück",anyCar(backToOld))
if count then
for i,title in ipairs(GROUPS)do
if count[i]>0 then p:link(string.format("%s (%d)",title,count[i]),groupPages[i])end
end
end
p:link("Lack: 830 Farben",paintHome)
p:link("Felgen: 475 Stück",rimPage)
p:link("Scheibentönung",tintPage)
p:link("Neonlicht",neonPage)
p:link("Motor, Bremsen, Fahrwerk",basePage)
p:link("Fahrverhalten",handling)
p:link("Nitro, Dach, Türen, Licht",extraPage)
p:link("Werksausführungen",kitPage2)
p:link("Gespeicherte Tunings",tunesPage)
p:action(vise.exports.has("neon.teile")and SLOWLY or "Passende Teile einlesen",anyCar(function(v)
readShop(v)
if next(shop.slots)==nil then return note("Das Spiel nennt für dieses Fahrzeug keine Teile")end
buildTuning(fillGroups())
note("Fertig, die passenden Teile stehen jetzt oben")
end))
if crashed then p:info("Beim letzten Einlesen ist das Spiel abgestürzt")end
end
tunePage.enter=function()
local v=car()
if v and shop.car==v and next(shop.slots)then return end
buildTuning(v and quickShop(v)and fillGroups()or nil)
if not v then
tunePage:info("Setz dich in ein Fahrzeug, dann stehen hier alle Teile")
elseif not vise.exports.has("neon.teile")then
tunePage:info("neon-teile.luau fehlt im Ordner scripts")
end
end
buildTuning(nil)
return{page=tunePage,keep=keepExtras,build=buildExtras,named=function()buildPaint()WAIT(0)buildRims()buildBase()buildRaces()WAIT(0)buildVersions()end,links=spawnLinks}
end)()
local function usePed(name)
local key,kind=vh.find_model(name)
if not key or kind~="ped" then return note("Keine Person mit dem Namen " .. name)end
local ped=vh.spawn_ped(key,ahead(0,4),facing()+math.pi)
if not ped then return note("Das Spiel hat " .. name .. " abgelehnt")end
spawned[#spawned+1]=ped
end
local function buildPeds()
local p=P.peds
p:action("Name eintippen",function()
askText("Modellname","",function(text)usePed(text:lower())end)
end)
shelf(p,D.peds,function(sub,name)sub:action(nice(name),function()usePed(name)end)end)
end
local function buildMoney()
local WALLET,BANK=0x96F2DE61,0x545AA73A
local function points(n)
local t,k=string.format("%d",n),1
while k>0 do t,k=string.gsub(t,"^(%d+)(%d%d%d)","%1.%2")end
return t
end
local function cash(where_,amount,what)
return function()
local done=false
if amount<0 and where_==BANK then
done=(N("gY",-amount)or 0)>0
end
local balance=N("gX",where_,done and 0 or amount)
if not balance or balance<0 then return note("Das Konto ist gerade nicht erreichbar")end
note(what .. ": " .. points(balance).. " Dollar")
end
end
local p=P.money
p:info("Geld bleibt im Spielstand")
local function row(sign,where_,what,list)
for _,n in ipairs(list)do p:action(string.format("%s: %s %s",what,sign>0 and "+" or "-",points(n)),cash(where_,n*sign,what))end
end
local function empty(where_,what)
local asked=-10000
p:action(what .. " ganz leeren",function()
local have=N("gX",where_,0)
if not have or have<0 then return note("Das Konto ist gerade nicht erreichbar")end
if have==0 then return note(what .. " ist schon leer")end
if now - asked>6000 then
asked=now
return note("Noch einmal Enter: " .. points(have).. " Dollar sind dann weg")
end
asked=-10000
cash(where_,-have,what)()
end)
end
p:head("Kontostand")
p:action("Bank anzeigen",cash(BANK,0,"Bank"))
p:action("Geldbörse anzeigen",cash(WALLET,0,"Geldbörse"))
p:head("Geld dazu")
row(1,BANK,"Bank",{1000,10000,100000,1000000})
row(1,WALLET,"Geldbörse",{1000,5000})
p:head("Geld weg")
row(-1,BANK,"Bank",{1000,10000,100000,1000000})
empty(BANK,"Bank")
row(-1,WALLET,"Geldbörse",{1000,5000})
empty(WALLET,"Geldbörse")
end
local GUNS={{"Pistole",0x29EB8AE0},{"MP",0x42A2194A},{"Schrotflinte",0x2E40179C},{"Sturmgewehr",0x298D4E30}}
if not GUNS[S.guardGun] then S.guardGun=1 end
local MAX_GUARDS=7
local guards,stay,attackUntil={},false,0
local function group()
local g=N("d7",me())
if not g then
g=N("d5",0)
if g then
N("dR",me(),g,true)
N("dP",g,999.0)
end
end
return g
end
local function join(ped)
local g=group()
if g then N("dS",ped,g)end
end
local function sweep()
for i=#guards,1,-1 do
if not alive(guards[i].ped)then table.remove(guards,i)end
end
end
local function isGuard(ped)
for _,g in ipairs(guards)do
if g.ped==ped then return true end
end
return false
end
local function hire(ped)
sweep()
if #guards>=MAX_GUARDS then return note("Mehr als " .. MAX_GUARDS .. " Bodyguards gehen nicht")end
N("b4",ped,true,true)
join(ped)
N("e3",ped,N("d8",me()))
N("dV",ped,2)
N("dQ",ped,60)
N("e0",ped,true)
vh.give_weapon(ped,GUNS[S.guardGun][2])
guards[#guards+1]={ped=ped}
if stay then N("fC",ped,-1)end
note(#guards ..(#guards==1 and " Bodyguard" or " Bodyguards"))
end
local function newGuard()
sweep()
if #guards>=MAX_GUARDS then return note("Mehr als " .. MAX_GUARDS .. " Bodyguards gehen nicht")end
local key=vh.find_model("s_m_x_aa_privatesecurityhighend_00")
local ped=key and vh.spawn_ped(key,ahead(1.5,-2),facing())
if not ped then return note("Das Spiel hat den Bodyguard abgelehnt")end
hire(ped)
end
local function dismiss()
for _,g in ipairs(guards)do
if there(g.ped)then
N("dJ",g.ped)
vh.delete_entity(g.ped)
end
end
guards,stay={},false
end
local function lookAfterGuards()
sweep()
if #guards==0 or stay or now<attackUntil or car()then return end
local at=where(me())
for _,g in ipairs(guards)do
local d=distance(where(g.ped),at)
if N("dD",g.ped,nil)then
g.running=nil
elseif d>8 and not g.running then
N("fA",g.ped,me(),-1,3.0,3.0)
g.running=true
elseif d<4 and g.running then
N("f5",g.ped,true,false)
join(g.ped)
g.running=nil
end
end
end
local function target()
local e=aimedAt()
if e and N("aZ",e)and not(e==me())then return e end
local ped=closestPed(where(me()),15.0)
if ped and ped~=me()and not isGuard(ped)and alive(ped)then return ped end
return nil
end
local function onTarget(f)
return function()
local ped=target()
if not ped then return note("Niemand in der Nähe")end
f(ped)
end
end
local function fight(ped,foe)N("f9",ped,foe,0,16,0,0)end
local function buildGuards()
local p=P.guards
p:clear()
p:action("Bodyguard rufen",newGuard)
p:action("Person im Visier anheuern",onTarget(function(ped)
if isGuard(ped)then return note("Gehört schon zu dir")end
hire(ped)
end))
local names={}
for i,g in ipairs(GUNS)do names[i]=g[1] end
pick(p,"Waffe für neue Bodyguards",names,"guardGun")
p:action("Folgt mir",function()
sweep()
stay=false
for _,g in ipairs(guards)do
N("f5",g.ped,true,false)
join(g.ped)
g.running=nil
end
note("Sie folgen dir")
end)
p:action("Bleibt hier",function()
sweep()
stay=true
for _,g in ipairs(guards)do N("fC",g.ped,-1)end
note("Sie bleiben hier")
end)
p:action("Greift an, worauf ich ziele",function()
local foe=aimedAt()
if not foe or not N("aZ",foe)then return note("Ziele zuerst auf jemanden")end
if isGuard(foe)then return note("Das ist einer von deinen Leuten")end
sweep()
attackUntil=now+15000
for _,g in ipairs(guards)do
g.running=nil
fight(g.ped,foe)
end
end)
p:action("Alle entlassen",function()dismiss()note("Alle entlassen")end)
end
local function buildNpc()
local p=P.npc
p:info("Gilt für dein Ziel, sonst für die nächste Person")
p:action("Wer ist das?",onTarget(function(ped)
note((vh.model_name(vh.model_key(ped))or "Unbekannt").. ", Leben " .. N("aQ",ped))
end))
p:action("Einfrieren",onTarget(function(ped)N("aL",ped,true)end))
p:action("Auftauen",onTarget(function(ped)N("aL",ped,false)end))
p:action("Hände hoch",onTarget(function(ped)N("fB",ped,-1,me(),-1,1)end))
p:action("Greif mich an",onTarget(function(ped)fight(ped,me())end))
p:action("Bewaffnen",onTarget(function(ped)
note(vh.give_weapon(ped,GUNS[S.guardGun][2])and "Bewaffnet" or "Das Spiel gibt die Waffe nicht her")
end))
p:action("Verdoppeln",onTarget(function(ped)
local twin=vh.spawn_ped(vh.model_key(ped),ahead(1.5,3),facing())
if not twin then return note("Das Spiel hat die Kopie abgelehnt")end
spawned[#spawned+1]=twin
end))
p:action("Löschen",onTarget(function(ped)vh.delete_entity(ped)end))
end
local flying
local busy,undo=false,nil
local spots=store.get("spots",{})
local spotPage=newPage("Meine Orte")
local function land()
if there(flying)then
N("aL",flying,false)
N("b7",flying,true,true,false)
end
flying=nil
end
local function groundAt(x,y)
local z,normal=buffer.create(16),buffer.create(32)
if N("cH",{x=x,y=y,z=1000.0},z,normal)then return buffer.readf32(z,0)end
return nil
end
local function waterAt(x,y,ground)
local out=buffer.create(16)
for _,z in ipairs({ground+3,math.max(ground,0)+40})do
if N("hQ",{x=x,y=y,z=z},out)then
local w=buffer.readf32(out,0)
if w>ground+0.3 and w<ground+80 and w>-20 and w<300 then return w end
end
end
return ground<-0.5 and 0 or nil
end
local HEIGHTS={{40,1400},{140,700},{8,700},{280,600},{450,600},{650,600},{850,600}}
local function hover(mover,x,y,z)
N("f1",{x=x,y=y,z=z})
put(mover,{x=x,y=y,z=z})
WAIT(20)
return there(mover)
end
local function findGround(mover,x,y)
local start=now
while now - start<10000 do
for _,h in ipairs(HEIGHTS)do
local till=now+h[2]
while now<till do
if not hover(mover,x,y,h[1])then return nil end
local z=groundAt(x,y)
if z then
local same,first=now,now
while now - same<250 and now - first<1500 or not N("aX",mover)and now - first<700 do
if not hover(mover,x,y,z+1.2)then return nil end
local again=groundAt(x,y)
if again and math.abs(again - z)>0.3 then z,same=again,now end
end
return z
end
end
end
end
return nil
end
local function travel(x,y,z)
if busy then return note("Ein Teleport läuft schon")end
busy=true
later(function()
local mover=car()or me()
local from=where(mover)
local function free()
if there(mover)and not live.noclip then
N("aL",mover,false)
N("bH",mover,{x=0,y=0,z=0})
end
end
undo=function()
undo=nil
if there(mover)then put(mover,from)end
free()
end
local good,ground=pcall(function()
N("aL",mover,true)
if not z then return findGround(mover,x,y)end
local start=now
repeat hover(mover,x,y,z)until now - start>3000 or now - start>250 and N("aX",mover)
return z
end)
busy=false
if not undo then return end
if not good or not ground or not there(mover)then
undo()
if not good then vise.log("NEON Trainer: " .. tostring(ground))end
vise.log(string.format("NEON Trainer: Teleport nach %.0f %.0f: kein Boden",x,y))
return note("Dort wurde kein Boden gefunden, du bist wieder am alten Platz")
end
undo=nil
local top=z or(waterAt(x,y,ground)or ground)+1.2
put(mover,{x=x,y=y,z=top})
vise.log(string.format("NEON Trainer: Teleport nach %.0f %.0f, Boden %.1f",x,y,ground))
free()
for _=1,10 do
WAIT(200)
if not there(mover)or live.noclip or busy then return end
if where(mover).z<ground - 3 then
put(mover,{x=x,y=y,z=(groundAt(x,y)or ground)+1.5})
N("bH",mover,{x=0,y=0,z=0})
end
end
end)
end
local function toWaypoint()
if not N("cA")then return note("Setze zuerst einen Wegpunkt auf der Karte")end
local w=N("cB")
travel(w.x,w.y)
end
local buildTravel
local function setNoclip(on)
live.noclip=on
if not on then land()end
end
local function buildSpots()
spotPage:clear()
spotPage:action("Diesen Ort speichern",function()
local at=where(car()or me())
askText("Name des Ortes","Ort " ..(#spots+1),function(text)
spots[#spots+1]={name=text,x=at.x,y=at.y,z=at.z}
store.set("spots",spots)
buildSpots()
note(text .. " gespeichert")
end)
end)
if #spots>0 then
spotPage:action("Letzten Ort löschen",function()
table.remove(spots)
store.set("spots",spots)
buildSpots()
end)
end
for _,s in ipairs(spots)do spotPage:action(s.name,function()travel(s.x,s.y,s.z)end)end
end
local placePages={}
for i,g in ipairs(D.places)do
local sub=newPage(g.title)
for _,s in ipairs(g)do sub:action(s[1],function()travel(s[2],s[3])end)end
placePages[i]=sub
end
function buildTravel()
local p=P.travel
p:clear()
p:action("Zum Wegpunkt",toWaypoint)
p:toggle("No-Clip (Ende)",live.noclip,setNoclip)
p:info("W A S D, Leertaste hoch, Strg runter, Umschalt schnell")
p:link("Meine Orte",spotPage)
for i,g in ipairs(D.places)do p:link(g.title,placePages[i])end
end
local function down(key)return input.is_down(key)and 1 or 0 end
local function fly()
local e=car()or me()
if flying and not(flying==e)then land()end
if not e then return end
flying=e
N("aL",e,true)
N("b7",e,false,false,false)
if busy or ask then return end
local ahd,side,up=down("W")- down("S"),down("D")- down("A"),down("SPACE")- down("CTRL")
if ahd==0 and side==0 and up==0 then return end
local p,c=where(e),N("a7")
local x,y,z=p.x - c.x,p.y - c.y,p.z - c.z
local len,flat=math.sqrt(x*x+y*y+z*z),math.sqrt(x*x+y*y)
if len<0.01 or flat<0.01 then return end
local step=(input.is_down("SHIFT")and 80.0 or 18.0)*N("cG")
put(e,{
x=p.x+(x/len*ahd+y/flat*side)*step,
y=p.y+(y/len*ahd - x/flat*side)*step,
z=p.z+(z/len*ahd+up)*step,
})
end
local WEATHER={
{"Sonnig","sunny"},{"Klar","am_clear"},{"Bewölkt","clouds"},{"Bedeckt","overcast"},{"Nebel","fog"},
{"Nieselregen","drizzle"},{"Regen","rain"},{"Starkregen","am_heavyrain"},{"Gewitter","am_thunder_storm"},
{"Hurrikan","hurricane"},
}
local function setSpeed(i)
live.slow=i
if i==1 then N("cJ",1.0)end
end
local function buildWorld()
local p=P.world
p:clear()
local names,hours={"Vom Spiel"},{}
for i,w in ipairs(WEATHER)do names[i+1]=w[1] end
for h=0,23 do hours[h+1]=string.format("%02d:00",h)end
p:choice("Wetter",names,live.weather,function(i)
live.weather=i
if i==1 then return N("cD")end
N("cK",vise.joaat(WEATHER[i - 1][2]),true,true,false,0.0,2,false)
end)
p:choice("Uhrzeit",hours,live.hour,function(i)
live.hour=i
N("aH",i - 1,0,0,false)
end)
p:toggle("Uhr anhalten",live.clock,function(on)
live.clock=on
N("aG",on,false)
end)
p:choice("Zeitlupe",{"Aus","75%","50%","25%","10%"},live.slow,setSpeed)
p:choice("Schwerkraft",{"Normal","Wenig","Sehr wenig","Keine"},live.gravity,function(i)
live.gravity=i
N("cX",i - 1)
end)
local amount={"Keine","Halb","Normal","Doppelt","Dreifach"}
pick(p,"Verkehr",amount,"traffic",function()More.crowd("traffic")end)
pick(p,"Fußgänger",amount,"people",function()More.crowd("people")end)
switch(p,"Fußgänger fliehen","flee")
switch(p,"Keine Streifenpolizei","noCops")
More.world(p)
p:head("Aufräumen")
p:action("Umgebung räumen (50 m)",function()N("cC",where(me()),50.0,0)end)
p:action("Explosion vor mir",function()N("bL",ahead(0,15),2,1.0,true,false,1.0)end)
p:action("Alles löschen, was ich gespawnt habe",function()
local n=0
for _,e in ipairs(spawned)do
if not isGuard(e)and vh.delete_entity(e)then n=n+1 end
end
spawned,lastCar={},nil
local v=car()
if v then spawned[1],lastCar=v,v end
note(n .. " gelöscht")
end)
end
local function buildScreen()
local p=P.screen
p:clear()
More.looks(p)
switch(p,"Tacho","speedo")
switch(p,"Koordinaten","coords")
More.screen(p)
More.about(p)
end
local function show()
local v=S.speedo and car()
if v and(not N("dI",me())or N("a0"))then v=nil end
hud.speed=v and N("aV",v)*3.6 or nil
local rpm=v and N("fI",v)or -1
hud.rpm=rpm>=0 and rpm<30000 and rpm or nil
if v~=hud.car then hud.car,hud.top=v,8000 end
if hud.rpm and rpm>hud.top then hud.top=math.ceil(rpm/1000)*1000 end
hud.noclip=live.noclip
hud.coords=nil
if S.coords then
local at=where(me())
hud.coords=string.format("%.1f   %.1f   %.1f",at.x,at.y,at.z)
end
end
local Gfx,Play={snow=1},{}
do
local MANY={0.0,0.25,0.5,0.75,1,1.5,2.0,3.0,5.0}
local VALUES={
{"Helligkeit","bright","postfx_exposure",plus={-2,-1.5,-1,-0.5,0,0.5,1,1.5,2}},
{"Kontrast","contrast","postfx_contrast_amount",mal={0.6,0.7,0.8,0.9,1,1.1,1.2,1.35,1.5}},
{"Farbstärke","color","postfx_desaturation",mal={0,0.25,0.5,0.75,1,1.2,1.4,1.7,2}},
{"Leuchten der Lichter","bloom","postfx_intensity_bloom",mal=MANY},
{"Sonnenlicht","sun","light_dir_mult",mal={0,0.25,0.5,0.75,1,1.25,1.5,2,3}},
{"Linsenlichter","flare","postfx_lens_flares_intensity",mal=MANY},
{"Dunkler Rand","edge","postfx_vignette_intensity",plus={-1,-0.6,-0.4,-0.2,0,0.25,0.5,0.75,1},low=0},
{"Filmkörnung","grain","postfx_noise",plus={-1,-0.6,-0.4,-0.2,0,0.1,0.25,0.5,1},low=0},
{"Bewegungsunschärfe","blur","postfx_motionblurlength",mal=MANY},
}
local LOD={0.5,0.6,0.7,0.85,1,1.2,1.4,1.7,2.0}
local LOOKS={
{"Kräftig",color=7,contrast=6},{"Kino",contrast=7,color=4,edge=7,grain=6},
{"Neon-Nacht",color=8,contrast=7,bloom=8,edge=6},{"Klar und hell",bright=6,contrast=6,color=6,bloom=3},
{"Alter Film",color=3,contrast=4,edge=8,grain=8},{"Schwarz-Weiß",color=1,contrast=7,edge=6},
}
local FILTERS={
{"Kräftige Farben","PhotoMode_VibrancyMax"},{"Blasse Farben","PhotoMode_VibrancyMin"},{"Farbtemperatur hoch","PhotoMode_ColorTempMax"},
{"Farbtemperatur niedrig","PhotoMode_ColorTempMin"},{"Farbton 1","PhotoMode_ColorTintMax"},{"Farbton 2","PhotoMode_ColorTintMin"},
{"Lichter leuchten","PhotoMode_BloomMax"},{"Helle Schatten","PhotoMode_ShadowsBright"},{"Dunkle Schatten","PhotoMode_ShadowsDark"},
{"Foto-Filter 5","PhotoMode_FilterSpecial05"},{"Foto-Filter 6","PhotoMode_FilterSpecial06"},{"Foto-Filter 7","PhotoMode_FilterSpecial07"},
{"Foto-Filter 8","PhotoMode_FilterSpecial08"},{"Foto-Filter 9","PhotoMode_FilterSpecial09"},{"Foto-Filter 10","PhotoMode_FilterSpecial10"},
{"Hoher Kontrast","Mode_HiContrast"},{"Schwarz-Weiß (Busted)","Transition_BustedWastedBW"},{"Rückblende","MissionFlashback"},
{"Überwachungskamera","Equipment_CCTVLens"},{"Drohnenkamera","Equipment_DroneLens"},{"Röhrenfernseher","Overlay_ArcadeCabinetCRT"},
{"Nachtsichtgerät","EquipmentNightVision"},{"Spielautomat","ArcadeShooter_Base"},{"Zeitlupen-Look","Player_BulletTime"},
{"Adrenalin","Player_Adrenaline"},{"Amoklauf","Player_Rampage"},{"Party","PartyMode_01"},
}
for i,n in ipairs({"00","01","02","03","04","05","07","08","09","10","11","12","13","15"})do
table.insert(FILTERS,{"Spezial " .. i,"Cheat_Code_" .. n})
end
local G=store.get("grafik",{})
local held,missing,built={},{},false
local function hash(v)return vise.joaat(v[3])end
function Gfx.apply()
for _,v in ipairs(VALUES)do
local i,key=G[v[2]] or 5,hash(v)
local base=i~=5 and not missing[v[2]] and N("h8",key)
if base and base==base then
local value=v.mal and base*v.mal[i] or base+(v.plus and v.plus[i] or 0)
held[v[2]]=N("hL",key,math.max(value,v.low or value))
elseif held[v[2]] then
N("gZ",key)
held[v[2]]=nil
end
end
end
local on=nil
function Gfx.filter()
local name,strength=G.filter,0.25*(G.strength or 4)
if Gfx.snow>1 then name,strength="w_mod_misc_hail",Gfx.snow==2 and 0.6 or 1 end
if name then
N("bX",vise.joaat(name))
N("bV",strength)
elseif on then
N("bN")
end
on=name
end
local function save()store.set("grafik",G)end
local lot={
rest=120,none="Das geht gerade nicht.",kept="Ist eingestellt.",
snap=function()return table.clone(G)end,
valid=function()return true end,
back=function(st)
G=st
Gfx.apply()
Gfx.filter()
end,
}
local function try(_,item)
if item.look then
G={lod=G.lod}
for k,x in pairs(item.look)do if k~=1 then G[k]=x end end
else
G=table.clone(G)
G.filter=item.filter
end
Gfx.apply()
Gfx.filter()
return true
end
local function keepIt(st,item)
try(st,item)
save()
built=false
if item.filter and Gfx.snow>1 then note("Der Filter kommt, sobald der Schnee aus ist")else note("Grafik: " .. item.label)end
return true
end
local function row(p,x)
x.kind,x.lot,x.try,x.keep="action",lot,try,keepIt
push(p,x)
end
local filters,looks=newPage("Filter"),newPage("Fertige Looks")
row(filters,{label="Kein Filter"})
for _,f in ipairs(FILTERS)do row(filters,{label=f[1],filter=f[2]})end
row(looks,{label="Normal",look={}})
for _,l in ipairs(LOOKS)do row(looks,{label=l[1],look=l})end
local steps={"-4","-3","-2","-1","Vom Spiel","+1","+2","+3","+4"}
local function slider(p,label,key,after)
p:choice(label,steps,G[key] or 5,function(i)
G[key]=i~=5 and i or nil
save()
if after then after()end
end)
p.items[#p.items].bar=true
end
function Gfx.lod(i)
G.lod=i
save()
built=false
end
function Gfx.off()
G={}
save()
Gfx.apply()
Gfx.filter()
built=false
end
local function build(p)
p:clear()
p:head("Schnell")
p:link("Fertige Looks",looks)
p:link("Filter",filters)
p:choice("Filter-Stärke",{"25 %","50 %","75 %","100 %"},G.strength or 4,function(i)
G.strength=i
save()
Gfx.filter()
end)
p:head("Bild")
local gone_={}
for _,v in ipairs(VALUES)do
if missing[v[2]]==nil then
local now_=N("h8",hash(v))
local ok=now_==now_ and N("hL",hash(v),now_)
if ok then N("gZ",hash(v))end
missing[v[2]]=not ok
vise.log(string.format("NEON Trainer: Grafik %s = %.3f, %s",v[3],now_,ok and "geht" or "gibt es nicht"))
end
if missing[v[2]] then table.insert(gone_,v[1])else slider(p,v[1],v[2],Gfx.apply)end
end
Gfx.apply()
if #gone_==#VALUES then p:info("Diese Werte kann dein VISE nicht ändern")end
p:head("Leistung")
if Gfx.fast then p:link("Leistung und FPS",Gfx.fast.page)end
slider(p,"Sichtweite","lod")
p:head("Zurück")
p:action("Grafik zurücksetzen",function()
Gfx.off()
build(p)
note("Die Grafik ist wieder normal")
end)
built=true
end
P.gfx.enter=function()if not built then build(P.gfx)end end
local nextLook,nextFilter=0,0
function Gfx.frame()
if G.lod or Gfx.scale then N("f0",math.max(0.4,(LOD[G.lod] or 0.7)*(Gfx.scale or 1)))end
if current()==P.gfx and not built and #jobs==0 then later(function()build(P.gfx)end)end
if hud.stage then return end
if now>=nextLook then
nextLook=now+500
Gfx.apply()
end
if now>=nextFilter then
nextFilter=now+2000
if(G.filter or Gfx.snow>1)and N("bR")==-1 then Gfx.filter()end
end
end
function Gfx.stop()
G,Gfx.snow={},1
Gfx.apply()
Gfx.filter()
end
end
local function addMore()
More.links=Tune.links
local GUNMODE={"Normal","Löschen","Wegstoßen","Hochschleudern","Einfrieren","Anzünden","Hinteleportieren"}
if not GUNMODE[S.gun] then S.gun=1 end
local fun={}
local flown
local stormAt,holeAt
local function lookWay()
local p,c=where(car()or me()),N("a7")
local x,y,z=p.x - c.x,p.y - c.y,p.z - c.z
local len=math.max(math.sqrt(x*x+y*y+z*z),0.01)
return{x=x/len,y=y/len,z=z/len}
end
local function around(at,radius,only)
local out,self,mycar,home_={},me(),car(),where(me())
for kind=0,1 do
if not only or only==kind then
for _,e in ipairs(vh.near(at,radius,kind))do
if e~=self and e~=mycar and e~=lastCar and #out<60 and not isGuard(e)and there(e)then
local pos=where(e)
if distance(pos,at)<=radius and not(mycar and kind==0 and distance(pos,home_)<4)then
out[#out+1]={e=e,at=pos,d=distance(pos,at),ped=kind==0}
end
end
end
end
end
return out
end
local function push(e,x,y,z)
N("aI",e,1,{x=x,y=y,z=z},{x=0,y=0,z=0},0,false,true,true,false,true)
end
local function pushAway(n,c,radius,strength,up)
local x,y=n.at.x - c.x,n.at.y - c.y
local len=math.sqrt(x*x+y*y)
if len<0.05 then x,y,len=0,1,1 end
local k=strength*(1 - 0.5*math.min(1,n.d/radius))
push(n.e,x/len*k,y/len*k,k*up)
end
local function speedTo(e,x,y,z)N("bH",e,{x=x,y=y,z=z})end
function More.shot(e)
if S.gun==1 or e==me()or e==car()then return end
if S.gun==2 then vh.delete_entity(e)
elseif S.gun==3 then
local d,k=lookWay(),N("aZ",e)and 60 or 240
push(e,d.x*k,d.y*k,d.z*k+k/4)
elseif S.gun==4 then push(e,0,0,N("aZ",e)and 50 or 160)
elseif S.gun==5 then N("aL",e,true)
elseif S.gun==6 then N("bM",e,1.0,0,0)
else
local at=where(e)
put(car()or me(),{x=at.x,y=at.y,z=at.z+2})
end
end
More.arms=newPage("Waffen-Mods")
function More.weapons(p)
p:link("Waffen-Mods",More.arms)
pick(p,"Treffer-Effekt",GUNMODE,"gun")
p:action("Munition auffüllen",Gun.fillAll)
end
local function hop(v)push(v,0,0,7)speedTo(v,More.vx,More.vy,8)end
local function landCar()
if there(flown)then N("g5",flown,true)end
flown=nil
end
function More.car(p)
switch(p,"Immer sauber halten","carClean")
p:toggle("Fliegendes Auto",live.fly,function(on)live.fly=on if not on then landCar()end end)
switch(p,"Tasten: J springt, K gibt Schub","carKeys")
p:action("Zum Wegpunkt fahren lassen",inCar(function(v)
if not N("cA")then return note("Setze zuerst einen Wegpunkt auf der Karte")end
N("fG",v,N("cB"),20.0,0,0x104083,5.0,8.0)
note("Das Auto fährt zum Wegpunkt")
end))
p:action("Herumfahren lassen",inCar(function(v)
N("fF",me(),v,20.0,786603,false)
note("Das Auto fährt von allein")
end))
p:action("Selbst weiterfahren",inCar(function()N("f5",me(),true,false)end))
p:choice("Sirene",{"Aus","Nur Licht","Licht und Ton"},1,function(i)
local v=car()
if not v then return note("Du sitzt in keinem Fahrzeug")end
N("gV",v,i>1)
N("g6",v,i==2)
end)
p:action("Kennzeichen ändern",inCar(function(v)
askText("Kennzeichen, bis 8 Zeichen","",function(text)
text=string.sub(string.gsub(string.upper(text),"[^A-Z0-9 ]",""),1,8)
if text=="" or not there(v)then return end
local raw=buffer.create(16)
buffer.writestring(raw,0,text)
note(N("hN",v,raw)and "Kennzeichen: " .. text or "Dieses Fahrzeug nimmt kein Kennzeichen an")
end)
end))
end
local FLOOD,WAVES,SEA={0.0,1.0,3.0,6.0,12.0},{1.0,0.1,2.5,5.0},{-1,0,8,12}
local WINDS,WET={-1.0,0.0,12.0,45.0},{0.0,0.0,0.5,1.0}
local SNOW={{},{"am_drizzle",0.4,-1.0},{"am_drizzle",0.6,-1.0},{"am_rain",0.8,-1.0},{"am_heavyrain",1.0,-1.0},{"am_heavyrain",1.0,12.0}}
local function sky(name)
if not name then return N("cD")end
N("cK",vise.joaat(name),true,true,false,0.0,2,false)
end
local function setSnow(i)
local before=live.snow or 1
live.snow,Gfx.snow=i,i
if i==1 then
N("hO")
if before~=1 then sky(live.weather~=1 and WEATHER[live.weather - 1][2] or nil)end
N("cM",WINDS[live.wind or 1])
else
sky(SNOW[i][1])
N("hP",SNOW[i][2])
N("cM",SNOW[i][3])
end
Gfx.filter()
end
local function holdSky()
if(live.wind or 1)~=1 and(live.snow or 1)<6 then N("cM",WINDS[live.wind])end
if(live.waves or 1)~=1 then
N("hS",SEA[live.waves],true)
N("hR",WAVES[live.waves])
end
if(live.flood or 1)~=1 then N("hT",FLOOD[live.flood])end
if(live.wet or 1)~=1 then N("cL",WET[live.wet])end
if live.gravity~=1 then N("cX",live.gravity - 1)end
if(live.snow or 1)~=1 then N("hP",SNOW[live.snow][2])end
end
function More.world(p)
p:head("Wetter extra")
p:choice("Schnee",{"Aus","Einzelne Flocken","Leicht","Mittel","Stark","Schneesturm"},live.snow or 1,setSnow)
p:choice("Wind",{"Vom Spiel","Windstill","Stark","Sturm"},live.wind or 1,function(i)
live.wind=i
N("cM",WINDS[i])
end)
p:choice("Straßen",{"Vom Spiel","Trocken","Feucht","Nass"},live.wet or 1,function(i)
live.wet=i
if i==1 then N("cN")else N("cL",WET[i])end
end)
p:choice("Wellen",{"Vom Spiel","Glatt","Hoch","Riesig"},live.waves or 1,function(i)
live.waves=i
N("hS",SEA[i],i>1)
N("hR",WAVES[i])
end)
p:choice("Hochwasser",{"Aus","+1 m","+3 m","+6 m","+12 m"},live.flood or 1,function(i)
live.flood=i
N("hT",FLOOD[i])
end)
p:action("Blitz",function()N("cE")end)
p:head("Regeln")
switch(p,"Keine Sperrzonen","zones")
end
function More.crowdFrame()
local cars,folk=DENSITY[S.traffic],DENSITY[S.people]
if S.traffic~=3 then
N("fW",cars)
N("fS",cars)
N("gU",cars)
N("fP",cars)
end
if S.people~=3 then
N("dY",folk)
N("e4",math.min(folk,1))
N("eC",math.min(folk,1))
end
end
local function ambient(e)
local kind=N("aT",e)or 0
return not vh.own[e] and kind>=1 and kind<=5
end
More.around,More.ambient=around,ambient
function More.crowd(what)
later(function()
local cars,folk=DENSITY[S.traffic],DENSITY[S.people]
if what=="traffic" then
N("gT",math.max(1,cars))
N("fR",cars>0)
N("fQ",cars>0)
if cars<1 and not N("hF")then N("gI")end
WAIT(100)
if cars>0 then N("fJ")end
else
if folk<1 and not N("hF")then N("e5",true,true,true)end
WAIT(100)
if folk>0 then N("dA")end
end
end)
end
local nextHold=0
function More.hold()
if now<nextHold then return end
nextHold=now+2000
holdSky()
if S.traffic~=3 then N("gT",math.max(1,DENSITY[S.traffic]))end
end
function More.screen(p)
p:toggle("Nachtsicht",live.night,function(on)live.night=on N("bU",on)end)
p:toggle("Wärmebild",live.heat,function(on)live.heat=on N("bW",on)end)
end
local MOVES={
{title="Tanzen",{"Hip-Hop ruhig",0x24B4D1A8},{"Hip-Hop",0x2D4B22B4},{"Hip-Hop peinlich",0xEC6DDEF7},{"Hip-Hop mit Zigarette",0x74D2C4DA},
{"Latin ruhig",0x77B9DB1C},{"Latin",0x562CB17D},{"Latin wild",0xC8C29E86},{"Rock ruhig",0x34958448},{"Rock",0x6BDDE801},
{"Rock wild",0x7801796B},{"Rock extrem",0x2FA1F412},{"Techno ruhig",0x431C74E2},{"Techno",0x7785B0CE},{"Techno wild",0xAF92DD46},
{"Techno extrem",0xFC243571},{"Techno, Hände hoch",0x456735B1},{"Techno peinlich",0x554C8154},{"Betrunken",0x49BEC0A6}},
{title="Stehen",{"Jubeln",0x739EC644},{"Selfie",0x966B6182},{"Fotografieren",0x7A36875A},{"Am Handy",0xA98783F1},
{"Rauchen",0x53C5566F},{"Betrunken trinken",0x3F43F172},{"Wache stehen",0xAD5C9085},{"Angeln",0x9BD450A8},{"Burpees",0x281E9F1E},
{"Fenster putzen",0x435A0DA1},{"Pinkeln",0xA1FE7ED0}},
{title="Sitzen",{"Meditieren",0x49A7A885},{"Yoga",0xEF7C9ECA},{"Am Boden mit Handy",0x0567F8BF},{"Am Boden rauchen",0x5ECF315D}},
}
local function play(ped,hash)
N("fD",ped,hash,-1,true,0,N("aP",ped),false)
end
P.anim:action("Animation beenden",function()N("f5",me(),true,false)end)
shelf(P.anim,MOVES,function(sub,m)
sub:action(m[1],function()
if car()then return note("Steig zuerst aus")end
play(me(),m[2])
end)
end)
local function crowd(f,radius,most)
return function()
local n=0
for _,x in ipairs(around(where(me()),radius,0))do
if n<most and alive(x.e)then f(x.e)n=n+1 end
end
note(n==0 and "Niemand in der Nähe" or n ..(n==1 and " Person macht mit" or " Personen machen mit"))
end
end
local function buildFun()
local p=P.fun
p:clear()
Play.gravity(p)
p:head("Kräfte")
p:action("Druckwelle",function()
local c,hit=where(me()),around(where(me()),20)
for _,n in ipairs(hit)do pushAway(n,c,20,n.ped and 45 or 90,0.4)end
note(#hit .. " weggeschleudert")
end)
p:toggle("Kraftfeld",fun.field,function(on)fun.field=on end)
p:toggle("Alles schwebt",fun.float,function(on)fun.float=on end)
p:toggle("Wirbelsturm vor mir",fun.storm,function(on)fun.storm,stormAt=on,on and ahead(0,30)or nil end)
p:toggle("Schwarzes Loch vor mir",fun.hole,function(on)fun.hole,holeAt=on,on and ahead(0,25)or nil end)
p:toggle("Meteoritenregen",fun.meteor,function(on)fun.meteor=on end)
p:head("Leute")
p:action("Alle tanzen",crowd(function(e)play(e,MOVES[1][math.random(#MOVES[1])][2])end,40,25))
p:action("Alle Hände hoch",crowd(function(e)N("fB",e,-1,me(),-1,1)end,40,25))
p:action("Alle beruhigen",crowd(function(e)N("f5",e,true,false)end,60,40))
p:action("Alle einfrieren",crowd(function(e)N("aL",e,true)end,60,60))
p:action("Alle auftauen",crowd(function(e)N("aL",e,false)end,120,60))
p:action("Massenschlägerei",function()
local all=around(where(me()),50,0)
if #all<2 then return note("Zu wenig Leute in der Nähe")end
for i=1,math.min(#all,20)do fight(all[i].e,all[i % math.min(#all,20)+1].e)end
note("Los geht's")
end)
p:head("Autos")
p:action("Autos hochwerfen",function()
local all=around(where(me()),40,1)
for _,n in ipairs(all)do push(n.e,0,0,160)end
note(#all .. " Autos")
end)
p:action("Autos in der Nähe sprengen",function()
local all=around(where(me()),60,1)
for i,n in ipairs(all)do
if n.d>10 and i<=12 then N("bL",n.at,2,1.0,true,false,0.6)WAIT(120)end
end
end)
end
local LOOKS={design=1,color=1,scale=11,side=1,glass=1,glow=true,anim=true}
function More.looks(p)
local names,sizes,colors={},{},{"Vom Design"}
for i,d in ipairs(DESIGNS)do names[i]=d[1] end
for i,t in ipairs(THEMES)do colors[i+1]=t[1] end
for i=1,17 do sizes[i]=45+5*i .. " %" end
local function look()setLook(S)end
p:head("Aussehen")
pick(p,"Design",names,"design",look)
pick(p,"Größe",sizes,"scale",look)
p.items[#p.items].bar=true
pick(p,"Farbe",colors,"color",look)
pick(p,"Seite",{"Links","Rechts"},"side",look)
pick(p,"Hintergrund",{"Dicht","Leicht durchsichtig","Durchsichtig"},"glass",look)
for _,t in ipairs({{"Leuchteffekte","glow"},{"Animationen im Menü","anim"}})do
p:toggle(t[1],S[t[2]],function(on)
S[t[2]]=on
keep()
look()
end)
end
p:action("Aussehen zurücksetzen",function()
for k,v in pairs(LOOKS)do S[k]=v end
keep()
look()
More.rebuild()
note("Aussehen zurückgesetzt")
end)
p:head("Anzeige")
pick(p,"Ton beim Öffnen",{"Aus","Leise","Normal","Laut"},"sound",function(i)
ding.level=i
ding.play()
end)
p:toggle("Live-Vorschau",S.preview,function(on)
S.preview,Live.on=on,on
keep()
end)
end
function More.about(p)
p:head("Über")
p:info("NEON Trainer 3.5, erstellt von Raicoon")
p:link("Updates",More.updates)
end
function More.build()buildFun()setLook(S)Live.on,ding.level=S.preview,S.sound end
local found=newPage("Suchergebnis")
function More.search()
askText("Wonach suchst du?","",function(text)
local want,seen,line,n=string.lower(text),{[found]=true},{home},0
found:clear()
while line[1] and #found.items<60 do
local p=table.remove(line,1)
if not seen[p] then
seen[p]=true
for _,item in ipairs(p.items)do
n=n+1
if n % 400==0 then WAIT(0)end
if item.kind~="info" and #found.items<60 and string.find(string.lower(item.label),want,1,true)then
table.insert(found.items,item)
end
if item.kind=="link" then table.insert(line,item.page)end
end
end
end
if #found.items==0 then return note("Nichts gefunden zu " .. text)end
found.at=1
menu.stack={home,found}
end)
end
local slowed=false
local function aimSlow()
local aiming=S.aimslow~=1 and not hud.pose and not hud.stage and N("eJ",N("eI"))
if aiming then
N("cJ",AIMSLOW[S.aimslow])
elseif slowed then
N("cJ",SPEED[live.slow])
end
slowed=aiming
end
local nextFun,nextMeteor=0,0
local stopWalk
do
local alone=0
function stopWalk()
if now -(menu.left or -9999)>5000 or hud.stage then alone=0 return end
local p,moved=me(),math.abs(input.pad_axis("LX"))+math.abs(input.pad_axis("LY"))>0.25
for _,k in ipairs({"W","A","S","D"})do moved=moved or input.is_down(k)end
if moved or car()or live.noclip or N("aV",p)<0.7 or N("dG",p)or N("dB",p)then
alone=now
return
end
if alone>0 and now - alone>900 then
vise.log(string.format("NEON Trainer: Figur lief von allein, angehalten (Steuerung %.2f %.2f)",
N("d0",0,vise.joaat("INPUT_MOVE_LR")),N("d0",0,vise.joaat("INPUT_MOVE_UD"))))
N("f5",p,true,false)
alone=now
end
end
end
function More.frame(p)
stopWalk()
if S.focus and N("eT",p,0)<99.9 then fillFocus()end
aimSlow()
local v=car()
if flown and(not live.fly or flown~=v)then landCar()end
if live.fly and v and not live.noclip then
flown=v
N("g5",v,false)
local go=ask and 0 or(down("W")*45 - down("S")*15)*(input.is_down("SHIFT")and 2.5 or 1)
local d=lookWay()
speedTo(v,d.x*go,d.y*go,d.z*go)
end
if S.carKeys and v and not ask then
if input.just_pressed("J")then
local f,s=N("aO",v),N("aV",v)
More.vx,More.vy=f.x*s,f.y*s
hop(v)
end
if input.just_pressed("K")then
N("g3",v,N("aV",v)+20.0,false)
end
end
if fun.meteor and now>=nextMeteor then
nextMeteor=now+600
local c,a,d=where(p),math.random()*6.283,14+math.random()*35
local x,y=c.x+math.cos(a)*d,c.y+math.sin(a)*d
local z=groundAt(x,y)
if not z or math.abs(z - c.z)>40 then z=c.z end
N("bL",{x=x,y=y,z=z},2,1.0,true,false,0.4)
end
if now<nextFun then return end
nextFun=now+200
if fun.field then
local c=where(p)
for _,n in ipairs(around(c,8))do pushAway(n,c,8,14,0.15)end
end
if fun.float then
local c=where(p)
for _,n in ipairs(around(c,35))do speedTo(n.e,0,0,n.at.z<c.z+9 and 2.5 or 0.2)end
end
if fun.storm then
for _,n in ipairs(around(stormAt,45))do
local x,y=n.at.x - stormAt.x,n.at.y - stormAt.y
local len=math.max(math.sqrt(x*x+y*y),1)
x,y=x/len,y/len
local pull=len>10 and -9 or 5
speedTo(n.e,-y*20+x*pull,x*20+y*pull,n.at.z<stormAt.z+25 and 7 or -4)
end
end
if fun.hole then
for _,n in ipairs(around(holeAt,45))do
local x,y,z=holeAt.x - n.at.x,holeAt.y - n.at.y,holeAt.z+5 - n.at.z
local len=math.max(math.sqrt(x*x+y*y+z*z),1)
speedTo(n.e,x/len*16,y/len*16,z/len*16)
end
end
end
local wasDriving
function More.slow(p,v)
if S.stamina then
if tireless~=p then OFF.stamina()end
tireless=p
setTireless(p,true)
N("e9",p,100.0)
end
if S.regen and alive(p)then
local h,most=N("aQ",p)or 0,N("aR",p,false)or 0
if h>0 and h<most then N("bD",p,math.min(h+5,most),nil,false,false)end
end
if S.armour then fillArmour()end
if S.breath then
N("eU",0,true)
N("dX",p,FLAG.drowns,false)
end
if S.belt then
N("dX",p,FLAG.belt,true)
N("dT",p,1)
end
if S.clean then cleanUp()end
if S.indoors then
if not v and N("c0",N("bZ",p)or 0)then
N("e1",p,3.0)
wasDriving=true
elseif wasDriving then
OFF.indoors()
wasDriving=false
end
end
if S.zones then N("eV")end
if S.carClean and v then N("fX",v,0.0)end
end
function More.off()
table.clear(fun)
live.fly=false
landCar()
if slowed then N("cJ",1.0)slowed=false end
if(live.snow or 1)~=1 then setSnow(1)end
if(live.wet or 1)~=1 then N("cN")end
if(live.waves or 1)~=1 then N("hS",-1,false)end
if(live.wind or 1)~=1 then N("cM",-1.0)end
if(live.waves or 1)~=1 then N("hR",1.0)end
if(live.flood or 1)~=1 then N("hT",0.0)end
if live.night then N("bU",false)end
if live.heat then N("bW",false)end
if S.traffic~=3 then
N("gT",1.0)
N("fR",true)
N("fQ",true)
end
live.wet,live.snow,live.wind,live.waves,live.flood,live.night,live.heat=1,1,1,1,1,false,false
end
end
addMore()
function Play.addFast()
local Fast={}
Gfx.fast=Fast
local F=store.get("leistung",{})
local page_,built=newPage("Leistung und FPS"),false
local NAMES={"Eigene Einstellung","Schön","Ausgewogen","Schnell","Maximal"}
local SETS={
{},{},{shade=2,parked=2,cars=2},{shade=3,parked=3,cars=3,clean=2,lod=2},
{shade=3,parked=4,cars=3,far=true,rail=true,clean=3,lod=1},
}
local PARKED,CARLOD,GOALS,CLEAN={1,0.5,0.2,0},{1.0,0.7,0.45},{30,40,50,60,75,90,120},{0,180000,60000}
local build
local function save(hand)
if hand then F.set=nil end
store.set("leistung",F)
built=false
end
local set,seen,home_={},{},nil
local nextCars,nextFolk=0,0
local function each(kind,fn)
for _,e in ipairs(vh.near(home_,150,kind))do
if there(e)then fn(e)end
end
end
local mine,last
local function tidyCar(e)
if e==mine or e==last or e==lastCar or not More.ambient(e)or distance(where(e),home_)>130 then return end
local empty,keepIt=true,false
for seat=-1,2 do
local ped=N("fH",e,seat)
if there(ped)then
empty=false
if ped==me()or isGuard(ped)or not More.ambient(ped)then keepIt=true end
end
end
if keepIt then return end
if empty then return vh.delete_entity(e)end
for seat=-1,2 do
local ped=N("fH",e,seat)
if there(ped)then vh.delete_entity(ped)end
end
end
local function tidyPed(e)
if e==me()or isGuard(e)or not More.ambient(e)or distance(where(e),home_)>130 then return end
if not N("dC",e,false,false,false)then vh.delete_entity(e)end
end
local function dress(e)
local shade=F.shade==3 or F.shade==2 and e~=mine
local want=(shade and 10 or 0)+(e~=mine and F.cars or 1)
if want~=(set[e] or 1)then
N("g8",e,shade and 0 or 3)
N("gA",e,CARLOD[want % 10])
end
seen[e]=want~=1 and want or nil
end
function Fast.clean(all)
local c=where(me())
N("bS",c,150.0)
if all then N("bT",c,150.0)end
local n=0
if not N("hF")then
for _,x in ipairs(More.around(c,150))do
if n<20 and(all or x.d>25)and N("b1",x.e)and More.ambient(x.e)then
vh.delete_entity(x.e)
n+=1
end
end
end
return n
end
local fps,level,calm,hold,since,frames,sum,count=nil,0,0,10000,nil,0,0,0
local function measure()
local n=N("cF")or 0
if since and now - since<500 then return end
local passed=since and now - since or 0
if passed>0 and passed<1500 and n>frames then
local f=(n - frames)*1000/passed
fps=fps and fps*0.5+f*0.5 or f
sum,count=sum+f,count+1
end
since,frames=now,n
if count<4 then return end
local mean,goal=sum/count,GOALS[F.goal or 4]
sum,count=0,0
if not F.auto or hud.stage or mean<8 then return end
if mean<goal*0.94 then
if calm<0 then hold=math.min(hold*2,120000)end
level,calm=math.min(level+1,8),0
elseif mean>=goal*0.98 then
calm=math.max(calm,0)+2000
if level>0 and calm>=hold then level,calm=level - 1,-1 end
end
end
local nextClean,nextHold,held=0,0,{}
local function lights(on,what)
if on~=(held[what] or false)or on and now>=nextHold then
held[what]=on
if what=="far" then
N("bO",on)
else
local run=not on and S.traffic~=1
N("fR",run)
N("fQ",run)
end
end
end
function Fast.frame()
if F.show or F.auto then measure()end
if not F.auto then level=0 end
hud.fps=F.show and fps and{math.floor(fps+0.5),GOALS[F.goal or 4],F.auto and level}or nil
if current()==page_ and not built and #jobs==0 then later(build)end
if hud.stage then return end
local k=1 - level*0.06
Gfx.scale=level>0 and k or nil
local parked=PARKED[F.parked or 1]
if level>0 then
local cars=DENSITY[S.traffic]*(1 - level*0.08)
N("fW",cars)
N("fS",cars)
N("gU",cars)
parked=math.min(parked,1 - level*0.08)
end
if parked<1 then N("fP",math.min(parked,DENSITY[S.traffic]))end
lights(F.far or false,"far")
lights(F.rail or false,"rail")
if now>=nextHold then nextHold=now+2000 end
local busy_=(F.shade or 1)>1 or(F.cars or 1)>1 or next(set)~=nil or next(seen)~=nil
if busy_ or S.traffic==1 or S.people==1 then
home_,mine,last=where(me()),car(),N("eH")
if(busy_ or S.traffic==1)and now>=nextCars then
nextCars=now+1000
each(1,function(e)
if busy_ then dress(e)end
if S.traffic==1 then tidyCar(e)end
end)
set,seen=seen,{}
end
if S.people==1 and now>=nextFolk then
nextFolk=now+1000
each(0,tidyPed)
end
end
local every=CLEAN[F.clean or 1]
if every==0 then nextClean=0
elseif nextClean==0 then nextClean=now+every
elseif now>=nextClean then
nextClean=now+every
Fast.clean(false)
end
end
function build()
local p=page_
p:clear()
local function pick_(label,options,key)
p:choice(label,options,F[key] or 1,function(i)F[key]=i>1 and i or nil save(true)end)
end
local function flag(label,key,free)
p:toggle(label,F[key] or false,function(on)F[key]=on or nil save(not free)end)
end
p:head("Schnell")
p:choice("Profil",NAMES,F.set or 1,function(i)
local keep_={show=F.show,auto=F.auto,goal=F.goal}
if i>1 then
F=table.clone(SETS[i])
for key,x in keep_ do F[key]=x end
F.set,F.lod=i,nil
Gfx.lod(SETS[i].lod)
else F.set=nil end
save()
end)
flag("FPS-Anzeige","show",true)
p:head("FPS-Automatik")
flag("Von allein regeln","auto",true)
local goals={}
for i,g in ipairs(GOALS)do goals[i]=g .. " FPS" end
p:choice("Ziel",goals,F.goal or 4,function(i)F.goal,level,hold=i,0,10000 save()end)
p:head("Autos und Licht")
pick_("Schatten von Scheinwerfern",{"Vom Spiel","Nur mein Auto","Keine"},"shade")
pick_("Geparkte Autos",{"Vom Spiel","Weniger","Wenige","Keine"},"parked")
pick_("Ferne Autos vereinfachen",{"Vom Spiel","Etwas","Stark"},"cars")
flag("Ferne Lichter aus","far")
flag("Züge und Boote aus","rail")
p:head("Aufräumen")
p:action("Jetzt aufräumen",function()
local n=Fast.clean(true)
note(n>0 and "Aufgeräumt, " .. n .. " Wracks und Tote weg" or "Aufgeräumt")
end)
pick_("Von allein aufräumen",{"Aus","Alle 3 Minuten","Jede Minute"},"clean")
built=true
end
function Fast.off()
F={}
save()
end
function Fast.stop()
F={}
lights(false,"far")
lights(false,"rail")
mine=car()
if next(set)or next(seen)then
home_=where(me())
each(1,dress)
end
end
page_.enter=function()if not built then build()end end
Fast.page=page_
end
Play.addFast()
local Studio={}
local function addStudio()
local CLOTHES={"T-Shirts und Tops","Hemden","Sweatshirts","Kapuzenpullis","Jacken und Mäntel","Westen","BHs und Bikini-Oberteile",
"Bodys und Badeanzüge","Kleider und Einteiler","Overalls","Hosen","Kurze Hosen","Röcke","Bikini-Hosen","Leggings","Schuhe","Socken",
"Hüte und Mützen","Helme","Masken","Brillen","Kopfhörer","Ketten","Uhren","Armbänder","Ringe","Handschuhe","Taschen","Schutzwesten",
"Ganze Outfits","Sonstiges","Frisuren","Haarfarbe","Bart","Bartfarbe","Augenbrauen","Make-up","Fingernägel","Tattoos","Piercings und Ohrringe",
"Zahnschmuck","Brusthaar","Weiteres am Körper"}
local TOPS,LEGS,BRAS="tshirts tanktops shirts sweatshirts hoodies dress swimsuit costume cycling","pants shorts skirts undies dress swimsuit costume cycling","bras lingerie"
local PLACES={TOPS,TOPS,TOPS,TOPS,"jackets coats","vests gilets",BRAS .. " " .. TOPS,TOPS .. " " .. LEGS .. " " .. BRAS,TOPS .. " " .. LEGS,TOPS .. " " .. LEGS,
LEGS,LEGS,LEGS,LEGS,LEGS,"shoes boots","socks","hats","helmets","masks bandanas","shades goggles","headphones","necklaces neckwear","watches",
"bracelets","rings","gloves","backpacks handbags dufflebags slings bagstraps","armortorso armorarm armorleg",
TOPS .. " " .. LEGS .. " " .. BRAS .. " jackets coats vests","","hair hairstrands","haircolor","beard","","browscolor","","fingernails","","piercings"}
local OWN={"tshirts tanktops","shirts","sweatshirts","hoodies",[7]=BRAS,[8]="swimsuit",[9]="dress",[10]="costume cycling",[11]="pants",[12]="shorts",
[13]="skirts",[14]="undies",[15]="pants cycling"}
local function tags(list)
local out={}
for name in string.gmatch(list or "","%S+")do
for _,front in ipairs({"","alt","proxy"})do table.insert(out,vise.joaat(front .. name))end
end
return out
end
local function clear(c,list)
for _,tag in ipairs(tags(list))do N("cV",c,tag)end
end
local function collection()
local c=N("cW")
if not c or c % 65536==65535 then return nil end
return c
end
local function free(c)N("cU",c)end
local function listOf(c)
local out={}
for i=0,199 do
local one=N("h7",c,i)
if not one or one=="0x0000000000000000" then break end
out[i+1]=one
end
return out
end
local function loadLook(c)
if not N("hG",c)then return nil end
for _=1,60 do
local look=N("cP",c)
if look and N("cS",look)then return look end
WAIT(50)
end
return nil
end
local function wear(ped,look)N("c2",ped,look,false)end
local function dress(ped,list,change)
local c=collection()
if not c then return false end
local ok,done=pcall(function()
local missing=0
for _,one in ipairs(list)do
if not N("cT",c,one)then missing+=1 end
end
if #list==0 then N("cO",ped,c)end
if change and change(c)==false then return false end
local look=loadLook(c)
if not look or me()~=ped then return false end
wear(ped,look)
return true,missing
end)
free(c)
if not ok then error(done,0)end
return done
end
local own={}
local lot={
rest=180,miss="Das passt dieser Figur nicht.",none="Die Kleidung ist gerade nicht erreichbar.",
snap=function()
local ped=me()
if not alive(ped)then return nil end
local c=collection()
if not c then return nil end
local look=N("cO",ped,c)and loadLook(c)
if not look then
free(c)
return nil
end
return{ped=ped,c=c,look=look,list=listOf(c)}
end,
valid=function(st)return me()==st.ped end,
back=function(st)
if me()==st.ped then wear(st.ped,st.look)end
free(st.c)
end,
done=function(st)free(st.c)end,
}
local function first(st)if not own[st.ped] then own[st.ped]=st.list end end
local function kitOf(hash)
local info=buffer.create(128)
local kit=N("c4",hash,info)and buffer.readu32(info,0x18)or 0
return string.format("0x44E21C90%08X",kit~=0 and kit or hash)
end
local function insertPiece(c,cat,hash)
clear(c,PLACES[cat])
return N("cT",c,kitOf(hash))
end
local function tryPiece(st,item)
st.on=nil
local ok=dress(st.ped,st.list,function(c)
if item.ids then return insertPiece(c,item.cat,item.ids[item.value])end
clear(c,OWN[item.cat] or PLACES[item.cat])
return true
end)
if ok then st.on,st.value=item,item.value else wear(st.ped,st.look)end
return ok
end
local function keepPiece(st,item)
if(st.on~=item or st.value~=item.value)and not item.try(st,item)then
note(item.lot.miss)
return false
end
first(st)
note(item.say or item.label .. " angezogen")
return true
end
local outfits=store.get("outfits",{})
local function tryList(st,item)
st.on=nil
local ok=dress(st.ped,item.list)
if ok then st.on,st.value=item,item.value else wear(st.ped,st.look)end
return ok
end
local function tryNear(st,item)
st.on=nil
local ped=closestPed(where(st.ped),15.0)
if not ped or ped==st.ped or not there(ped)then return false end
local c=collection()
if not c then return false end
local list=N("cO",ped,c)and listOf(c)or{}
free(c)
if #list==0 or not dress(st.ped,list)then
wear(st.ped,st.look)
return false
end
st.on,st.value=item,item.value
return true
end
local savedPage=newPage("Gespeicherte Outfits")
local function buildOutfits()
local p=savedPage
p:clear()
p:action("Dieses Outfit speichern",function()
if #outfits>=12 then return note("Mehr als 12 passen nicht, lösche erst eins")end
local ped=me()
local c=collection()
if not c then return note(lot.none)end
local list=N("cO",ped,c)and listOf(c)or{}
free(c)
if #list==0 then return note(lot.none)end
local male=N("dF",ped)
askText("Name des Outfits","",function(text)
table.insert(outfits,{name=text,male=male,list=list})
store.set("outfits",outfits)
buildOutfits()
note(text .. " gespeichert")
end)
end)
if #outfits>0 then
p:action("Letztes Outfit löschen",function()
table.remove(outfits)
store.set("outfits",outfits)
buildOutfits()
end)
end
local male=N("dF",me())
for _,o in ipairs(outfits)do
if o.male==male then
push(p,{kind="action",label=o.name,list=o.list,lot=lot,try=tryList,keep=keepPiece})
end
end
if #outfits>0 then p:info("Zeigt nur Outfits, die zur Figur passen")end
end
savedPage.enter=buildOutfits
local loaded={}
local function pieces(cat,who)
local key=cat .. "." .. who
if loaded[key] or not vise.exports.has("neon.kleidung")then return loaded[key] end
local rows,from={},1
while true do
local text,nextFrom=vise.exports.call("neon.kleidung",key,from)
if not text then break end
for line in string.gmatch(text,"[^\n]+")do
local parts=string.split(line,"\t")
local names,ids={},{}
for i=2,#parts do
ids[i - 1],names[i - 1]=num(parts[i],1,5),string.sub(parts[i],6)
end
table.insert(rows,{parts[1],names,ids})
end
from=nextFrom
WAIT(0)
end
loaded[key]=rows
return rows
end
local pages={}
local LOOK={"top","top","top","top","top","top","top","all","all","all","legs","legs","legs","legs","legs","feet","feet","face","face","face","face",
"face","top","hand","hand","hand","hand","all","top","all","all","face","face","face","face","face","face","hand","all","face","face","top","all"}
P.clothes.look,savedPage.look="all","all"
for cat,title in ipairs(CLOTHES)do
local p=newPage(title)
p.look=LOOK[cat]
pages[cat]=p
p.enter=function()
local who=N("dF",me())and 1 or 2
if p.who==who then return end
local rows=pieces(cat,who)
p:clear()
if not rows then return p:info("neon-kleidung.luau fehlt im Ordner scripts")end
p.who=who
if cat<=29 or cat==32 or cat==34 or cat==40 then
push(p,{kind="action",label="Ausziehen",cat=cat,lot=lot,try=tryPiece,keep=keepPiece,say=title .. ": ausgezogen"})
if cat>31 then p.items[1].label="Entfernen" end
end
for i,r in ipairs(rows)do
push(p,{kind="choice",label=r[1],options=r[2],ids=r[3],value=1,cat=cat,lot=lot,try=tryPiece,keep=keepPiece})
if i % 150==0 then WAIT(0)end
end
if #rows==0 then p:info("Für diese Figur gibt es hier nichts")end
end
end
local function randomOutfit(st,item)
st.on=nil
local who=N("dF",st.ped)and 1 or 2
local wish={}
for _,cat in ipairs({who==1 and math.random()<0.6 and 1 or who==2 and math.random()<0.3 and 9 or 1,11,16,18,21})do
if not(cat==11 and wish[1] and wish[1][1]==9)and(cat<17 or math.random()<0.5)then
if cat==11 and math.random()<0.4 then cat=12 end
local rows=pieces(cat,who)
if rows and #rows>0 then
local r=rows[math.random(#rows)]
table.insert(wish,{cat,r[3][math.random(#r[3])]})
end
end
end
local ok=dress(st.ped,st.list,function(c)
for _,w in ipairs(wish)do insertPiece(c,w[1],w[2])end
return #wish>0
end)
if ok then st.on,st.value=item,item.value else wear(st.ped,st.look)end
return ok
end
local function buildClothes()
local p=P.clothes
p:clear()
p:link("Gespeicherte Outfits",savedPage)
push(p,{kind="action",label="Zufälliges Outfit",lot=lot,try=randomOutfit,keep=keepPiece,say="Neues Outfit"})
push(p,{kind="action",label="Kleidung der nächsten Person",lot=lot,try=tryNear,keep=keepPiece,say="Kleidung kopiert"})
p:action("Eigene Kleidung zurück",function()
local ped=me()
local list=own[ped]
if not list then return note("Du trägst noch deine eigene Kleidung")end
if not dress(ped,list)then return note(lot.none)end
own[ped]=nil
note("Eigene Kleidung ist wieder an")
end)
for cat=1,31 do
if cat==1 then p:head("Kleidung")elseif cat==16 then p:head("Schuhe und Zubehör")end
p:link(CLOTHES[cat],pages[cat])
end
p:head("Haare und Körper")
for cat=32,42 do
if cat~=39 then p:link(CLOTHES[cat],pages[cat])end
end
end
local morph={}
local function park(e,on)
if on then N("f6",e,false,true)end
N("dK",e,on)
N("aL",e,on)
N("bE",e,on)
N("b7",e,not on,not on,false)
N("bI",e,not on)
if not on then
N("bA",e,true)
N("bB",e,true)
end
end
local function change(e)return N("eS",0,e,true,false,false)end
local function restore(quick)
local orig,ped,now_=morph.orig,morph.ped,me()
if not orig then return false end
if not there(orig)then
morph.orig=nil
vise.log("NEON Trainer: die eigene Figur ist nicht mehr da")
return false
end
morph.busy=true
if now_~=orig then
local at=car()and ahead(2.5,0)or where(now_)
local dir=N("aP",now_)
if now_==ped then
put(orig,at)
N("bC",orig,dir)
change(orig)
for _=1,quick and 0 or 60 do
if me()==orig then break end
WAIT(50)
end
end
end
park(orig,false)
N("eO",0,true,0)
if ped and me()~=ped then vh.delete_entity(ped)end
morph.busy=false
if not quick and me()==ped and there(ped)then
park(orig,true)
return false
end
morph.orig,morph.ped=nil,nil
return true
end
local people={
kept="Das bist jetzt du.",hint="Nur ein Hologramm. Enter verwandelt dich.",rest=450,miss="Diese Person konnte das Spiel nicht laden.",none="Steig zuerst aus dem Fahrzeug aus.",
snap=function()
if car()or live.noclip or not alive(me())then return nil end
return{me=me()}
end,
valid=function(st)return me()==st.me and not car()end,
back=function(st)if st.ped then vh.delete_entity(st.ped)end end,
}
Show.people=people
local function tryPerson(st,item)
if st.ped then vh.delete_entity(st.ped)end
st.ped,st.on,st.pos=nil,nil,nil
local key=vh.find_model(item.model)
st.at=ahead(0,2.5)
local ped=key and vh.spawn_ped(key,st.at,facing()+math.pi)
if not ped then return false end
st.ped,st.on=ped,item
N("dK",ped,true)
N("bE",ped,true)
N("aL",ped,true)
N("b7",ped,false,false,false)
N("b3",ped,120,false)
return true
end
local function keepPerson(st,item)
if N("hF")then
note("Nicht während einer Mission")
return false
end
if st.on~=item and not tryPerson(st,item)then
note(people.miss)
return false
end
local new,old=st.ped,me()
morph.busy=true
Show.solid(new)
change(new)
for _=1,80 do
if me()==new then break end
WAIT(50)
end
if me()~=new then
morph.busy=false
note("Das Spiel lässt die Verwandlung gerade nicht zu")
return false
end
st.ped=nil
if morph.orig and old==morph.ped then
vh.delete_entity(old)
else
morph.orig=old
park(old,true)
end
morph.ped=new
park(new,false)
N("eO",0,true,0)
morph.busy=false
note("Du bist jetzt " .. item.label .. ". Vor dem Speichern zurückverwandeln")
return true
end
function Studio.people()
local p=P.morph
p:clear()
p:action("Wieder ich selbst",function()
if not morph.orig then return note("Du bist schon du selbst")end
note(restore()and "Du bist wieder du selbst" or "Das klappt gerade nicht, versuch es gleich noch mal")
end)
p:info("Vorher speichern, verwandelt nicht speichern")
for _,g in ipairs(D.peds)do
local sub=newPage("Werden: " .. g.title)
for i,name in ipairs(g)do
push(sub,{kind="action",label=nice(name),model=name,lot=people,try=tryPerson,keep=keepPerson})
if i % 200==0 then WAIT(0)end
end
p:link(string.format("%s (%d)",g.title,#g),sub)
end
end
local shot={speed=3,zoom=5,hints=true}
local function gameHud(on)
if shot.hidden==not on then return end
shot.hidden=not on
N("bY",on)
end
local FLY={2,6,15,40,120}
local ZOOM={15,25,35,45,55,70,90,110}
local function camPlace(v)return N("f3",v,{x=0,y=0,z=0})end
local function camOff(quick)
local cam=shot.cam
if not cam then return end
shot.cam,hud.cam,shot.play=nil,nil,nil
gameHud(true)
N("aA",false,true,quick and 0 or 250,true,false,0)
if N("a5",cam)then
N("aB",cam,false)
N("a3",cam,false)
end
N("eY")
local e=shot.held
shot.held=nil
if not there(e)then return end
if quick then
N("aL",e,false)
else
later(function()
for _=1,60 do
if N("aX",e)then break end
WAIT(100)
end
if there(e)and not shot.cam then N("aL",e,false)end
end)
end
end
local pose={}
local function show_(cam,always)
if always or not N("a9",cam)then
N("aB",cam,true)
N("aA",true,false,0,true,false,0)
end
end
local DOOR,PLASTER={"prop_am_door_ufo_black_to_black_01a"},{"prop_am_wall_plaster_clean_tall_mid_01a"}
local WALLS={
{"Schwarz",{"le_sphere_ufo_orrery_black",8},DOOR},
{"Schwarz 2",{"prop_am_bowling_ball_01a",8},DOOR},
{"Schwarz 3",DOOR},
{"Wand",PLASTER},
{"Umgebung"},
}
local BLOCK_ALL={vise.joaat("INPUT_LOOK_LR"),vise.joaat("INPUT_LOOK_UD")}
local GLOW_={{"dunkel",0.4,-1},{"normal",1,0},{"hell",2.5,0.8},{"sehr hell",6,1.6}}
local view=store.get("gunshop2",{wall=1,light=2})
local OFF={"light_dir_mult","light_natural_amb_down_intensity","light_natural_amb_up_intensity","light_artificial_int_down_intensity",
"light_artificial_int_up_intensity","light_exterior_bounce_intensity","light_natural_amb_down_col_r","light_natural_amb_down_col_g",
"light_natural_amb_down_col_b","light_natural_amb_up_col_r","light_natural_amb_up_col_g","light_natural_amb_up_col_b",
"light_directional_amb_col_r","light_directional_amb_col_g","light_directional_amb_col_b","sky_new_intensity_sky","sky_new_intensity_aerial",
"fog_density","postfx_intensity_bloom","postfx_lens_flares_intensity"}
local dark_=nil
local function dark(on)
local EV=vise.joaat("postfx_exposure")
if on and not dark_ then
local ev,held=N("h8",EV),{}
dark_={held=held,ev=ev and ev==ev and math.abs(ev)<20 and ev or nil}
for _,name in ipairs(OFF)do
if N("hL",vise.joaat(name),0)then table.insert(held,name)end
end
vise.log(string.format("NEON Trainer: dunkel mit %d von %d Lichtwerten, Belichtung %s",#held,#OFF,tostring(dark_.ev)))
elseif not on and dark_ then
for _,name in ipairs(dark_.held)do N("gZ",vise.joaat(name))end
if dark_.ev then N("gZ",EV)end
dark_=nil
end
if on and dark_.ev and dark_.light~=view.light then
dark_.light=view.light
N("hL",EV,dark_.ev+GLOW_[view.light][3])
end
end
local wall={}
local function add(a,b,k)return{x=a.x+b.x*k,y=a.y+b.y*k,z=a.z+b.z*k}end
local function unit(a)
local l=math.sqrt(a.x*a.x+a.y*a.y+a.z*a.z)
return l>0.01 and{x=a.x/l,y=a.y/l,z=a.z/l}or nil
end
local function cross(a,b)return{x=a.y*b.z - a.z*b.y,y=a.z*b.x - a.x*b.z,z=a.x*b.y - a.y*b.x}end
local sizes={}
local function sizeOf(key)
if not key then return nil end
if not sizes[key] then
local a,b=buffer.create(32),buffer.create(32)
N("cI",key,a,b)
local function at(i)return buffer.readf32(a,i),buffer.readf32(b,i)end
local x0,x1=at(0)
local y0,y1=at(4)
local z0,z1=at(8)
local s={x=x1 - x0,y=y1 - y0,z=z1 - z0}
if not(s.x>0 and s.y>0 and s.z>0 and s.x+s.y+s.z<500)then return nil end
sizes[key]={mid={x=(x0+x1)/2,y=(y0+y1)/2,z=(z0+z1)/2},s=s}
end
return sizes[key]
end
local function gunOf(ped)
local e=N("hV",ped,0)
return there(e)and e or nil
end
local function wallOff()
for _,x in ipairs(wall)do vh.delete_entity(x.e)end
wall={busy=wall.busy}
end
local function wallOn(n)
wall.busy,wall.n=true,n
later(function()
for i=2,#WALLS[n] do
local name,radius=WALLS[n][i][1],WALLS[n][i][2]
local c,key=pose.c or where(me()),vise.mm3_64(name)
if not pose.gun or view.wall~=n then break end
N("f2",key)
local e=tracked("h0",key,{x=c.x,y=c.y,z=c.z - 3},false)
N("f4",key)
if not e then
vise.log("NEON Trainer: Hintergrund " .. name .. " kam nicht")
continue
end
N("b4",e,true,true)
if not pose.gun or view.wall~=n then
vh.delete_entity(e)
break
end
N("b7",e,false,false,false)
N("aL",e,true)
local d=sizeOf(key)or{mid={x=0,y=0,z=0},s=radius and{x=0.057,y=0.057,z=0.057}or{x=3,y=0.2,z=3}}
local k=radius and radius*2/d.s.z or math.clamp(6/math.min(math.max(d.s.x,d.s.y),d.s.z),1,8)
N("cY",e,k)
N("bI",e,true)
table.insert(wall,{e=e,k=k,d=d,r=radius})
vise.log(string.format("NEON Trainer: Hintergrund %s, Größe %.2f %.2f %.2f, mal %.1f",name,d.s.x,d.s.y,d.s.z,k))
end
wall.busy=false
end)
end
local function body(ped,gun,hide)
if hide then
N("b3",ped,0,false)
else
N("b2",ped)
if not S.invisible then N("bI",ped,true)end
end
for i=1,14 do
local e=N("hV",ped,i)
if there(e)and e~=gun and e~=ped then N("bI",e,not hide)end
end
if gun then
N("b2",gun)
N("bI",gun,true)
end
end
local function poseOff(quick)
if not pose.cam then return end
if pose.gun then
quick=true
if there(pose.ped)then body(pose.ped,gunOf(pose.ped),false)end
wallOff()
dark(false)
gameHud(true)
N("cJ",SPEED[live.slow])
hud.stage=nil
end
N("aA",false,true,quick and 0 or 250,true,false,0)
N("aB",pose.cam,false)
N("a3",pose.cam,false)
if there(pose.ped)then N("aL",pose.ped,false)end
pose,hud.pose={},nil
end
local FOCUS={all={0,2.9},top={0.3,1.7},legs={-0.4,1.9},feet={-0.8,1.2},face={0.66,0.85},hand={0.05,1.3}}
local function posePlace(ped)
local c,a,d,h=where(ped),pose.turn,pose.d,pose.h
local side=(S.side==2 and -1 or 1)*0.2
local flat=d*math.cos(pose.tilt)
local at={x=c.x - math.sin(a)*flat,y=c.y+math.cos(a)*flat,z=c.z+h+d*math.sin(pose.tilt)}
return at,{x=-pose.tilt,y=0,z=a+math.pi+side}
end
local function turned(a,b)return(a - b+math.pi)%(2*math.pi)- math.pi end
local function gunFrame(ped,dt)
local gun=gunOf(ped)
if not gun then return end
block(BLOCK_TYPING)
block(BLOCK_ALL)
if now - pose.born>350 then N("cJ",0.01)end
if not ask then
if input.just_pressed("L")then
view.light=view.light % #GLOW_+1
store.set("gunshop2",view)
note("Licht: " .. GLOW_[view.light][1])
end
if input.just_pressed("H")then
view.wall=view.wall % #WALLS+1
store.set("gunshop2",view)
note("Hintergrund: " .. WALLS[view.wall][1])
end
end
if now - pose.hid>200 then
pose.hid=now
body(ped,gun,true)
end
dark(true)
local size=sizeOf(vh.model_key(gun))or{mid={x=0,y=0,z=0},s={x=0.5,y=0.1,z=0.2}}
local function at(x,y,z)return N("aW",gun,{x=x,y=y,z=z})end
local o=at(0,0,0)
local long,up=size.s.x>=size.s.y and at(1,0,0)or at(0,1,0),at(0,0,1)
long,up=unit(add(long,o,-1)),unit(add(up,o,-1))
if not long or not up then
local a=N("aP",ped)
long,up={x=-math.sin(a),y=math.cos(a),z=0},{x=0,y=0,z=1}
end
local c=at(size.mid.x,size.mid.y,size.mid.z)
local q=(not pose.c or now - pose.born<700 or distance(c,pose.c)>0.12 or distance(long,pose.long)>0.4 or distance(up,pose.up)>0.4)and 1 or 1 - math.exp(-0.6*dt)
pose.c=q<1 and add(pose.c,add(c,pose.c,-1),q)or c
pose.long=q<1 and unit(add(pose.long,add(long,pose.long,-1),q))or long
pose.up=q<1 and unit(add(pose.up,add(up,pose.up,-1),q))or up
c,long=pose.c,pose.long
local side=unit(cross(long,pose.up))or{x=1,y=0,z=0}
up=cross(side,long)
local wide=math.clamp(math.max(size.s.x,size.s.y,0.16),0.16,1.4)
local d=wide/(1.473*math.clamp(0.2+wide*0.3,0.24,0.5))
local turn,tilt,roll=-0.14,0.07,0.07
local ct,st=math.cos(tilt),math.sin(tilt)
local flat=add({x=side.x*math.cos(turn),y=side.y*math.cos(turn),z=side.z*math.cos(turn)},long,math.sin(turn))
local back=add({x=flat.x*ct,y=flat.y*ct,z=flat.z*ct},up,st)
local top=add({x=-flat.x*st,y=-flat.y*st,z=-flat.z*st},up,ct)
local fwd={x=-back.x,y=-back.y,z=-back.z}
local right=cross(fwd,top)
local cr,sr=math.cos(roll),math.sin(roll)
top,right=add({x=top.x*cr,y=top.y*cr,z=top.z*cr},right,sr),add({x=right.x*cr,y=right.y*cr,z=right.z*cr},top,-sr)
local eye=add(add(add(c,back,d),right,(S.side==2 and 1 or -1)*d*0.09),top,d*-0.06)
local rot={x=math.asin(math.clamp(fwd.z,-1,1)),y=0,z=0}
if math.abs(fwd.z)>0.999 then
rot.z=math.atan2(right.y,right.x)
else
rot.y,rot.z=math.atan2(-right.z,top.z),math.atan2(-fwd.x,fwd.y)
end
pose.eye,pose.rot=eye,rot
N("aC",pose.cam,eye,false)
N("aE",pose.cam,rot,2,false)
show_(pose.cam,true)
gameHud(false)
N("bY",false)
if wall.n~=view.wall and not wall.busy then
wallOff()
wallOn(view.wall)
end
for i,x in ipairs(wall)do
if there(x.e)then
local m,k=x.d.mid,x.k
if x.r then
put(x.e,add(add(eye,fwd,d+0.3+x.r),m,-k))
else
N("bG",x.e,x.d.s.x>=x.d.s.y and rot or{x=0,y=0,z=rot.z+math.pi/2},2,true)
local thick=math.min(x.d.s.x,x.d.s.y)*k/2
put(x.e,add(add(add(eye,fwd,d+0.3+i*0.05+thick - m.y*k),top,-m.z*k),right,-m.x*k))
end
end
end
local k,far=GLOW_[view.light][2],d*0.75+wide*0.5+0.1
local function lamp(b,t,l,power)N("bP",add(add(add(c,back,b*d),top,t*d),right,l*d),236,240,255,far,power*k)end
lamp(0.45,0.75,-0.15,3.0)
lamp(0.8,0.05,0.3,0.8)
lamp(-0.15,0.6,0.25,1.6)
if not pose.seen and now - pose.born>1000 then
pose.seen=true
vise.log(string.format("NEON Trainer: Waffenkamera %.1f m daneben, Waffe %.2f %.2f %.2f",distance(N("a6"),eye),size.s.x,size.s.y,size.s.z))
end
local sideways=S.side==2 and -1 or 1
local cx,half,tall=0.5+sideways*0.061,wide/(1.473*d)/2,size.s.z/(0.828*d)/2
hud.stage={math.max(cx - half*1.35 - 0.02,0.12),math.max(0.4275 - tall*1.9 - 0.03,0.2),math.min(cx+half*2.4+0.02,0.88),math.min(0.4275+tall*2.3+0.03,0.8)}
end
local function poseFrame()
local p=menu.open and current()
local want=p and p.look
local ped=me()
if pose.cam and(not want or(want=="gun" and gunOf(ped)~=nil)~=(pose.gun~=nil)or pose.ped~=ped or shot.cam or live.noclip or car()or not alive(ped))then return poseOff()end
if not want then return end
if not pose.cam then
if shot.cam or live.noclip or car()or not alive(ped)or pose.broken then return end
local f=FOCUS[want] or FOCUS.hand
pose={ped=ped,page=p,turn=facing()+0.25,tilt=0.05,h=f[1],d=f[2],toH=f[1],toD=f[2],time=now}
pose.mouse=N("a8",2)
if want=="gun" and gunOf(ped)then
pose.gun,pose.born,pose.hid=true,now,0
end
local at,rot=posePlace(ped)
local cam=N("a2",vise.joaat("DEFAULT_SCRIPTED_CAMERA"),at,rot,45,true,2)
if not cam or cam==0 or cam==-1 then
pose={broken=true}
return
end
pose.cam=cam
N("aB",cam,true)
N("aA",true,not pose.gun,pose.gun and 0 or 250,true,false,0)
N("aL",ped,true)
end
if pose.page~=p then
local f=FOCUS[want] or{pose.toH,pose.toD}
pose.page,pose.toH,pose.toD=p,f[1],f[2]
end
local dt=math.clamp((now - pose.time)/1000,0.001,0.1)
pose.time=now
if pose.gun then return gunFrame(ped,dt)end
block(BLOCK_TYPING)
local look=N("a8",2)
pose.turn+=turned(look.z,pose.mouse.z)
pose.tilt -=turned(look.x,pose.mouse.x)
pose.mouse=look
if not ask then
local function key(a,b)return(input.is_down(a)and 1 or 0)-(input.is_down(b)and 1 or 0)end
pose.turn+=key("D","A")*2.2*dt
pose.toH=math.clamp(pose.toH+key("W","S")*0.9*dt,-0.95,0.95)
pose.toD=math.clamp(pose.toD+key("F","R")*1.8*dt,0.45,5)
end
pose.tilt=math.clamp(pose.tilt,-0.5,1.1)
local k=1 - math.exp(-9*dt)
pose.h+=(pose.toH - pose.h)*k
pose.d+=(pose.toD - pose.d)*k
local at,rot=posePlace(ped)
N("aC",pose.cam,at,false)
N("aE",pose.cam,rot,2,false)
show_(pose.cam)
hud.pose={"ANSEHEN","A und D oder Maus: drehen","R und F: ran und weg     W und S: hoch und runter"}
end
local Tat={next=0,tries=0}
do
local mine,off=store.get("tattoos",{["1"]={},["2"]={}}),store.get("tattoos_weg",{["1"]={},["2"]={}})
local names,count={},{}
local top_,worn,found_=newPage("Tattoos"),newPage("Angelegte Tattoos"),newPage("Gefundene Tattoos")
local groups={{"Alle Tattoos","."},{"A bis C","^[%dA-C]"},{"D bis F","^[D-F]"},{"G bis K","^[G-K]"},{"L bis P","^[L-P]"},{"Q bis S","^[Q-S]"},{"T bis Z","^[T-Z]"},{"Patchwork","Patchwork"}}
local function who(ped)return N("dF",ped)and 1 or 2 end
local function id(kit)return string.upper(string.sub(kit,-8))end
local function set(list)
local out={}
for _,x in ipairs(list)do out[id(x)]=true end
return out
end
local function save()
store.set("tattoos",mine)
store.set("tattoos_weg",off)
end
local function compose(list,ped)
local w=tostring(who(ped))
local gone_,have,out=set(off[w]),{},{}
for _,x in ipairs(list)do
if not gone_[id(x)] and not have[id(x)] then
have[id(x)]=true
table.insert(out,x)
end
end
for _,x in ipairs(mine[w])do
if not have[id(x)] then
have[id(x)]=true
table.insert(out,x)
end
end
return out
end
local SWIM={{{12,0x70A8F865}},{{7,0xF766468A},{14,0x4651B553}}}
local function strip()
local ped=me()
local st=lot.snap()
if not st then
Tat.wait=now+6000
return note(lot.none)
end
st.bare=st.list
local ok=dress(ped,compose(st.list,ped),function(c)
for cat=1,29 do clear(c,PLACES[cat])end
for _,x in ipairs(SWIM[who(ped)])do
if not N("cT",c,kitOf(x[2]))then return false end
end
st.bare=listOf(c)
return #st.bare>0
end)
if not ok then
st.bare=st.list
wear(ped,st.look)
note("Umziehen ging nicht, die Kleidung bleibt an")
end
Tat.base=st
end
local function leave()
local st=Tat.base
Tat.base,Tat.next=nil,now+8000
if not st then return end
if me()==st.ped and not dress(st.ped,compose(st.list,st.ped))then wear(st.ped,st.look)end
free(st.c)
end
local tlot={rest=200,miss="Dieses Tattoo passt dieser Figur nicht.",none="Steig zuerst aus.",kept="Ist jetzt gestochen.",
snap=function()return Tat.base and me()==Tat.base.ped and lot.snap()or nil end,
valid=function(st)return Tat.base~=nil and me()==st.ped end,back=lot.back,done=lot.done}
local function try(st,item)
st.on=nil
local kit,have=kitOf(item.ids[item.value]),compose(Tat.base.bare,st.ped)
local ok=dress(st.ped,have,function(c)return set(have)[id(kit)] or N("cT",c,kit)end)
if ok then st.on,st.value=item,item.value else wear(st.ped,st.look)end
return ok
end
local function keepIt(st,item)
if(st.on~=item or st.value~=item.value)and not try(st,item)then
note(tlot.miss)
return false
end
local w=tostring(who(st.ped))
local all,list={},{}
for _,x in ipairs(item.ids)do all[id(kitOf(x))]=true end
for _,x in ipairs(mine[w])do if not all[id(x)] then table.insert(list,x)end end
if #list>=40 then
note("Mehr als 40 gehen nicht, entferne erst eins")
return false
end
local kit=kitOf(item.ids[item.value])
table.insert(list,kit)
mine[w]=list
for i=#off[w],1,-1 do if id(off[w][i])==id(kit)then table.remove(off[w],i)end end
names[id(kit)]=item.label
save()
note(item.label .. " gestochen")
return true
end
local STAGE={Outline="Umriss",Shaded="Schattiert",Colored="Farbig"}
local function row(p,r)
local kinds_={}
for i,x in ipairs(r[2])do kinds_[i]=STAGE[x] or x end
push(p,{kind="choice",label=r[1],options=kinds_,ids=r[3],value=1,lot=tlot,try=try,keep=keepIt})
end
local function learn(w)
if count[w] then return end
for i,r in ipairs(pieces(39,w)or{})do
for _,x in ipairs(r[3])do names[id(kitOf(x))]=r[1] end
if i % 40==0 then WAIT(0)end
end
count[w]=true
end
local function again()
local st=Tat.base
if st then dress(st.ped,compose(st.bare,st.ped))end
end
local function drop(x,w)
for i=#mine[w],1,-1 do if id(mine[w][i])==id(x)then table.remove(mine[w],i)end end
if not set(off[w])[id(x)] then table.insert(off[w],x)end
end
local function inked()
local st,out=Tat.base,{}
if not st then return out end
learn(who(st.ped))
for _,x in ipairs(compose(st.bare,st.ped))do
if names[id(x)] then table.insert(out,x)end
end
return out
end
function worn.enter()
worn:clear()
local list=inked()
if #list==0 then return worn:info(Tat.base and "Noch keine Tattoos" or "Steig zuerst aus")end
worn:info("Enter entfernt das Tattoo")
for _,x in ipairs(list)do
worn:action(names[id(x)],function()
if not Tat.base then return end
drop(x,tostring(who(Tat.base.ped)))
save()
again()
note(names[id(x)] .. " entfernt")
worn.enter()
end)
end
end
for _,g in ipairs(groups)do
local p=newPage("Tattoos: " .. g[1])
p.look,p.tattoo="all",true
g.page=p
function p.enter()
local w=who(me())
if p.who==w then return end
local rows=pieces(39,w)
p:clear()
if not rows then return p:info("neon-kleidung.luau fehlt im Ordner scripts")end
for i,r in ipairs(rows)do
if string.find(r[1],g[2])then row(p,r)end
if i % 150==0 then WAIT(0)end
end
if #p.items==0 then p:info("Hier gibt es für diese Figur nichts")end
p.who=w
end
end
for _,p in ipairs({top_,worn,found_})do p.look,p.tattoo="all",true end
function top_.enter()
local rows=pieces(39,who(me()))
top_:clear()
if not rows then return top_:info("neon-kleidung.luau fehlt im Ordner scripts")end
if car()then top_:info("Steig zuerst aus")end
top_:link("Angelegte Tattoos",worn)
top_:action("Tattoo suchen",function()
askText("Wie heißt das Tattoo?","",function(text)
found_:clear()
for _,r in ipairs(pieces(39,who(me()))or{})do
if string.find(string.lower(r[1]),string.lower(text),1,true)then row(found_,r)end
end
if #found_.items==0 then return note("Kein Tattoo mit " .. text)end
found_.at=1
if current()~=found_ then table.insert(menu.stack,found_)end
end)
end)
top_:head(#rows .. " Tattoos für diese Figur")
for _,g in ipairs(groups)do top_:link(g[1],g.page)end
top_:head("Verwalten")
top_:action("Alle Tattoos entfernen",function()
local list=inked()
if #list==0 then return note("Noch keine Tattoos")end
local w=tostring(who(Tat.base.ped))
for _,x in ipairs(list)do drop(x,w)end
save()
again()
note(#list .. " Tattoos entfernt")
end)
top_:toggle("Tattoos behalten",not store.get("tattoos_aus",false),function(on)store.set("tattoos_aus",not on)end)
end
function Tat.frame()
if Tat.busy then return end
local p=menu.open and current()
local ped=me()
local want=p and p.tattoo and not car()and not shot.cam and not live.noclip and alive(ped)and not morph.busy
if Tat.base and Tat.base.ped~=ped then
free(Tat.base.c)
Tat.base=nil
end
if want and not Tat.base and now>=(Tat.wait or 0)or not want and Tat.base then
Tat.busy=true
later(function()
local ok,why=pcall(want and strip or leave)
Tat.busy=false
if not ok then
Tat.wait=now+6000
error(why,0)
end
end)
end
end
function Tat.slow(ped)
if ped~=Tat.ped then Tat.ped,Tat.tries,Tat.next=ped,0,now+8000 end
if now<Tat.next or Tat.base or Tat.busy or menu.open or morph.orig or Tat.tries>=3 or not alive(ped)then return end
Tat.next=now+20000
local w=tostring(who(ped))
if #mine[w]==0 or store.get("tattoos_aus",false)or N("hF")then return end
later(function()
if Tat.base or menu.open or me()~=ped then return end
local c=collection()
if not c then return end
local list=N("cO",ped,c)and listOf(c)or{}
free(c)
if #list==0 then return end
local have,missing=set(list),false
for _,x in ipairs(mine[w])do missing=missing or not have[id(x)] end
if not missing then
Tat.tries=0
return
end
Tat.tries+=1
dress(ped,compose(list,ped))
end)
end
function Tat.stop()
if not Tat.base then return end
if me()==Tat.base.ped then wear(Tat.base.ped,Tat.base.look)end
free(Tat.base.c)
Tat.base=nil
end
for i,x in ipairs(home.items)do
if x.label=="Kleidung" then
table.insert(home.items,i+1,{kind="link",label="Tattoos",page=top_})
break
end
end
end
local function camOn()
if shot.cam then return end
poseOff(true)
if live.noclip then return note("Schalte zuerst No-Clip aus")end
shot.at=N("a7")
shot.rot=N("a8",2)
shot.look,shot.fov,shot.v=shot.rot,ZOOM[shot.zoom],{x=0,y=0,z=0}
local cam=N("a2",vise.joaat("DEFAULT_SCRIPTED_CAMERA"),shot.at,shot.rot,shot.fov,true,2)
if not cam or cam==0 or cam==-1 then return note("Die Kamera geht gerade nicht")end
shot.cam,shot.held,shot.time=cam,car()or me(),now
N("aB",cam,true)
N("aA",true,true,250,true,false,0)
N("aL",shot.held,true)
menu.open=false
end
local function both(a,b)return(input.is_down(a)and 1 or 0)-(input.is_down(b)and 1 or 0)end
function Studio.frame()
Tat.frame()
poseFrame()
local cam=shot.cam
if not cam then return end
if not there(me())or N("b1",me())or not N("a5",cam)then return camOff()end
local dt=math.clamp((now - shot.time)/1000,0.001,0.1)
shot.time=now
block(BLOCK)
block(BLOCK_TYPING)
local riding=Play.ride(dt)
local look,r=N("a8",2),shot.rot
local function turned(a,b)return(a - b+math.pi)%(2*math.pi)- math.pi end
local pitch,roll,yaw=r.x+turned(look.x,shot.look.x),r.y,r.z+turned(look.z,shot.look.z)
shot.look=look
if not ask and not riding then
if not menu.open then Play.keys()end
if not menu.open then
pitch+=both("UP","DOWN")*1.2*dt
yaw+=both("LEFT","RIGHT")*1.5*dt
if input.just_pressed("BACK")then return camOff()end
if input.just_pressed("ENTER")then
local e,to,dir=shot.held,shot.at,yaw
N("f1",to)
put(e,to)
N("bC",e,dir)
return camOff()
end
end
roll=math.clamp(roll+both("E","Q")*0.9*dt,-1.5,1.5)
shot.fov=math.clamp(shot.fov+both("F","R")*35*dt,10,115)
if input.just_pressed("X")then shot.hints=not shot.hints end
if input.just_pressed("C")then roll=0 end
end
pitch=math.clamp(pitch,-1.55,1.55)
local speed=(ask or riding)and 0 or FLY[shot.speed]*(input.is_down("SHIFT")and 3 or 1)
local f,s,u=both("W","S")*speed,both("D","A")*speed,both("SPACE","CTRL")*speed
local sx,cx,sz,cz=math.sin(pitch),math.cos(pitch),math.sin(yaw),math.cos(yaw)
local k,v,at=1 - math.exp(-8*dt),shot.v,shot.at
v={x=v.x+(-sz*cx*f+cz*s - v.x)*k,y=v.y+(cz*cx*f+sz*s - v.y)*k,z=v.z+(sx*f+u - v.z)*k}
at={x=at.x+v.x*dt,y=at.y+v.y*dt,z=at.z+v.z*dt}
if riding then at=shot.at else shot.v,shot.at,shot.rot=v,at,{x=pitch,y=roll,z=yaw}end
N("aC",cam,at,false)
N("aE",cam,shot.rot,2,false)
N("aD",cam,shot.fov)
show_(cam)
gameHud(shot.hints and not riding)
N("f3",at,v)
hud.cam=shot.hints and not riding and{"FREIE KAMERA","W A S D fliegen, Leertaste hoch, Strg runter, Umschalt schneller","Maus oder Pfeile: umsehen     Q E: kippen     C: gerade",
"R F: Zoom     Enter: hierher teleportieren","Fahrt: V Punkt setzen     N Punkt löschen     B abspielen","X: alle Anzeigen aus und an     Rücktaste: beenden"}or nil
end
local function buildCam()
local p=P.cam
p:clear()
p:action("Kamera starten",camOn)
p:action("Kamera beenden",function()camOff()end)
p:link("Kamerafahrten",Play.path)
p:choice("Tempo",{"Sehr langsam","Langsam","Normal","Schnell","Sehr schnell"},shot.speed,function(i)shot.speed=i end)
local names={}
for i,z in ipairs(ZOOM)do names[i]=z .. "°" end
p:choice("Bildwinkel",names,shot.zoom,function(i)shot.zoom,shot.fov=i,ZOOM[i] end)
p:toggle("Tastenhilfe zeigen",shot.hints,function(on)shot.hints=on end)
p:info("Zeitlupe, Uhrzeit und Wetter: Welt, Zeit und Wetter")
end
function Studio.slow(p)
Tat.slow(p)
if not morph.orig or morph.busy then return end
if p==morph.ped then
if not alive(p)then
morph.busy=true
later(function()
if restore()then note("Du bist wieder du selbst")end
morph.busy=false
end)
end
else later(function()
if morph.orig and me()~=morph.ped then
if there(morph.orig)then park(morph.orig,false)end
vh.delete_entity(morph.ped)
morph.orig,morph.ped=nil,nil
end
end)
end
end
function Studio.off(quick)
Tat.stop()
poseOff(quick)
camOff(quick)
if morph.orig then restore(true)end
end
Studio.shot,Studio.camOn,Studio.sizeOf,Studio.add=shot,camOn,sizeOf,add
function Studio.build()
buildClothes()
buildCam()
end
end
addStudio()
local Arms={}
do
local page=More.arms
page.look="gun"
local kept=store.get("wmods",{})
local broken,tested=store.get("wmodrisk",nil)~=nil,false
if broken then vise.log("NEON Trainer: Waffen-Mods sind aus, der letzte Versuch hat das Spiel beendet")end
local out=buffer.create(16)
local function held()
if not N("hU",me(),out,0,false)then return nil end
local hash=buffer.readu32(out,0)
local e=N("hV",me(),0)
if hash==0 or not there(e)then return nil end
return hash,e
end
local function has(e,part)return N("i5",e,part)end
local function stick(e,part)
if broken then return end
local list=buffer.create(64)
buffer.writeu32(list,0x08,1)
buffer.writeu32(list,0x0C,1)
buffer.writeu32(list,0x10,4)
buffer.writeu32(list,0x28,part)
if not tested then
store.set("wmodrisk",true)
vise.log(string.format("NEON Trainer: erster Waffen-Mod %08X",part))
end
local ok=N("i2",e,list)
if not tested then
tested=true
WAIT(700)
store.set("wmodrisk",nil)
vise.log("NEON Trainer: Waffen-Mod angenommen: " .. tostring(ok).. ", sitzt: " .. tostring(there(e)and has(e,part)))
end
end
local function drop(e,part)N("i9",e,part)end
local function change(st,part)
local hash,e=held()
if hash~=st.hash then return false end
if st.cur==part then return true end
if st.cur then drop(e,st.cur)end
if part then stick(e,part)end
st.cur=part
return true
end
local lots={}
local function lotOf(hash,n,parts)
local key=hash .. "." .. n
if not lots[key] then
lots[key]={
rest=160,miss="Das passt nicht an diese Waffe.",none="Nimm die Waffe zuerst in die Hand.",
snap=function()
local h,e=held()
if h~=hash or broken then return nil end
local old=kept[tostring(hash)] and kept[tostring(hash)][tostring(n)]
local cur=old and old[1]~=0 and old[1] or nil
if not cur then
for i,x in ipairs(parts)do
if has(e,x[1])then
cur=x[1]
break
end
if i % 80==0 then WAIT(0)end
end
end
return{hash=hash,n=n,old=cur,cur=cur}
end,
valid=function(st)return held()==st.hash end,
back=function(st)change(st,st.old)end,
}
end
return lots[key]
end
local function tryMod(st,item)
if not change(st,item.part)then return false end
if not item.part then return true end
for _=1,6 do
local h,e=held()
if h~=st.hash then return false end
if has(e,item.part)then return true end
WAIT(50)
end
change(st,st.old)
return false
end
local function keepMod(st,item)
if not tryMod(st,item)then
note(item.label .. " passt nicht")
return false
end
local w,n=tostring(st.hash),tostring(st.n)
kept[w]=kept[w] or{}
local first=kept[w][n] and kept[w][n][2] or st.old or 0
kept[w][n]={item.part or 0,first}
store.set("wmods",kept)
for _,other in ipairs(current().items)do other.mark=other.part~=nil and other.part==item.part end
note(item.say or item.label .. " ist dran")
return true
end
local function unpackRow(text)
local list={}
for i,x in ipairs(string.split(text,"\t"))do list[i]={num(x,1,5),string.sub(x,6)}end
return list
end
local finishes={}
local function slotPage(hash,n,title,palette,parts)
local sub=newPage(title)
sub.look="gun"
sub.enter=function()
if #sub.items>0 then return end
if palette>0 then
if not finishes[palette] then finishes[palette]=unpackRow(vise.exports.call("neon.lacke",palette)or "")end
parts=finishes[palette]
end
local lot=lotOf(hash,n,parts)
push(sub,{kind="action",label="Nichts an diesem Platz",lot=lot,try=tryMod,keep=keepMod,say=title .. ": entfernt"})
local count={}
for i,x in ipairs(parts)do
local label=x[2]=="" and "Nr. " .. i or x[2]
count[label]=(count[label] or 0)+1
if count[label]>1 then label ..=" (" .. count[label] .. ")" end
push(sub,{kind="action",label=label,part=x[1],lot=lot,try=tryMod,keep=keepMod})
end
end
return sub
end
local built,shown={},nil
local function restoreAll()
local hash,e=held()
local mine=hash and kept[tostring(hash)]
if not mine then return note("An dieser Waffe ist nichts verändert")end
for _,x in pairs(mine)do
if x[1]~=0 then drop(e,x[1])end
if x[2]~=0 then stick(e,x[2])end
end
kept[tostring(hash)]=nil
store.set("wmods",kept)
note("Die Waffe ist wieder original")
end
page.enter=function()
local hash=held()
if shown==hash and hash then return end
page:clear()
shown=nil
if broken then
page:info("Beim letzten Versuch ist das Spiel abgestürzt")
page:action("Trotzdem noch einmal versuchen",function()
broken=false
store.set("wmodrisk",nil)
page.enter()
end)
return
end
if not vise.exports.has("neon.waffe")then return page:info("neon-waffen.luau fehlt im Ordner scripts")end
if not hash then return page:info("Nimm eine Waffe in die Hand und öffne das hier neu")end
if not vise.exports.call("neon.waffe",hash,1)then return page:info("Für diese Waffe gibt es keine Mods")end
if not built[hash] then
local rows={}
for n=1,40 do
local text=vise.exports.call("neon.waffe",hash,n)
if not text then break end
local title,palette,rest=string.match(text,"^([^\t]*)\t([^\t]*)\t?(.*)$")
local parts=rest~="" and unpackRow(rest)or{}
palette=tonumber(palette)
if palette>0 or #parts>0 then table.insert(rows,{title,slotPage(hash,n,title,palette,parts),string.find(title,":",1,true)or title=="Holz"})end
end
built[hash]=rows
end
page:head("Teile")
for _,r in ipairs(built[hash])do if not r[3] then page:link(r[1],r[2])end end
page:head("Farben und Muster")
for _,r in ipairs(built[hash])do if r[3] then page:link(r[1],r[2])end end
page:head("Zurück")
page:action("Waffe wieder original",restoreAll)
shown=hash
end
local lastGun,tries=nil,0
function Arms.slow()
if broken or next(kept)==nil or Live.lot or #jobs>0 then return end
local hash,e=held()
local mine=hash and kept[tostring(hash)]
if not mine then return end
if e~=lastGun then lastGun,tries=e,0 end
if tries>=4 then return end
tries+=1
later(function()
for _,x in pairs(mine)do
local h,gun=held()
if h~=hash then return end
if x[1]~=0 and not has(gun,x[1])then
if x[2]~=0 and x[2]~=x[1] then drop(gun,x[2])end
stick(gun,x[1])
elseif x[1]==0 and x[2]~=0 and has(gun,x[2])then
drop(gun,x[2])
end
end
end)
end
end
local function addPlay()
local shot,camOn,sizeOf,add=Studio.shot,Studio.camOn,Studio.sizeOf,Studio.add
local function sub(a,b)return{x=a.x - b.x,y=a.y - b.y,z=a.z - b.z}end
local function flat(a,b)return math.sqrt((a.x - b.x)^ 2+(a.y - b.y)^ 2)end
local function ray(from,to,skip)
local id=N("eX",from,to,-1,skip,7)
local hit,at,normal,e=buffer.create(16),buffer.create(32),buffer.create(32),buffer.create(16)
if N("eW",id,hit,at,normal,e,false)~=2 or buffer.readu8(hit,0)==0 then return nil end
return{x=buffer.readf32(at,0),y=buffer.readf32(at,4),z=buffer.readf32(at,8)},buffer.readstring(e,0,16)
end
Play.ray=ray
local function eyes()
local c,r=N("a7"),N("a8",2)
return c,{x=-math.sin(r.z)*math.cos(r.x),y=math.cos(r.z)*math.cos(r.x),z=math.sin(r.x)},r
end
local function aimRay(range)
local c,d=eyes()
local to=add(c,d,range)
local at,e=ray(c,to,me())
return at,e,to
end
local function speedOf(e,x,y,z)N("bH",e,{x=x,y=y,z=z})end
local last=0
local function step()
local dt=math.clamp((now - last)/1000,0.001,0.1)
last=now
return dt
end
local Bau={all={},turn=0,lift=0,tilt=0,loose=false,dist=25}
local home_,plans=newPage("Bau-Modus"),newPage("Meine Bauten")
local saved=store.get("bauten",{})
local function make(model,at)
local key=vise.mm3_64(model)
if not load(key)then return nil end
local e=tracked("h0",key,at,false)
N("f4",key)
if e then N("b4",e,true,true)end
return e,key
end
local function settle(x)
put(x.e,x.at)
N("bG",x.e,x.rot,2,true)
N("b2",x.e)
N("bI",x.e,true)
N("b7",x.e,true,true,false)
N("aL",x.e,not x.loose)
if x.loose then N("bA",x.e,true)end
table.insert(Bau.all,x)
end
local lot
lot={
rest=220,miss="Dieses Teil gibt das Spiel nicht her.",none="Steig zuerst aus und schalte No-Clip aus.",kept="Steht. Enter stellt noch eins hin.",
hint="Schau, wohin es soll. Q E drehen, R F hoch und runter, T G kippen, C gerade.",
snap=function()return alive(me())and not live.noclip and{}or nil end,
valid=function()return alive(me())end,
back=function(st)if st.e then vh.delete_entity(st.e)end end,
done=function()Live.item,Live.seen=nil,nil end,
}
local function try(st,item)
if st.e then vh.delete_entity(st.e)end
st.e=nil
local c=where(me())
local e,key=make(item.model,{x=c.x,y=c.y,z=c.z+1})
if not e then return false end
N("b7",e,false,false,false)
N("aL",e,true)
N("bI",e,true)
N("b3",e,150,false)
st.e,st.model,st.size,st.at=e,item.model,sizeOf(key),nil
return true
end
local function keep_(st,item)
if #Bau.all>=150 then return note("Mehr als 150 Teile gehen nicht")end
if not st.e or st.model~=item.model then
if not try(st,item)then return false end
end
for _=1,20 do
if st.at then break end
WAIT(20)
end
if not st.at then return false end
settle({e=st.e,model=st.model,at=st.at,rot=st.rot,loose=Bau.loose})
st.e=nil
note(string.format("%s steht (%d Teile)",item.label,#Bau.all))
return true
end
local function drop(i)
local x=table.remove(Bau.all,i)
if x then vh.delete_entity(x.e)end
end
function Bau.clear()while #Bau.all>0 do drop(#Bau.all)end end
local function pack()
local out={}
for _,x in ipairs(Bau.all)do
table.insert(out,string.format("%s %.2f %.2f %.2f %.3f %.3f %.3f %d",x.model,x.at.x,x.at.y,x.at.z,x.rot.x,x.rot.y,x.rot.z,x.loose and 1 or 0))
end
return table.concat(out,";")
end
local buildPlans
local function savePlan()
if #Bau.all==0 then return note("Es steht noch nichts")end
askText("Name für deinen Bau","Bau " ..(#saved+1),function(text)
local data,all=pack(),0
for _,s in ipairs(saved)do all+=#s[2] end
if all+#data>40000 then return note("Der Speicher ist voll, lösch zuerst einen alten Bau")end
table.insert(saved,{text,data})
store.set("bauten",saved)
buildPlans()
note(text .. " gespeichert")
end)
end
local function loadPlan(s)
local n,bad=0,0
note(s[1] .. " wird aufgebaut ...")
for part in string.gmatch(s[2],"[^;]+")do
local f=string.split(part," ")
local v={}
for i=2,8 do v[i]=tonumber(f[i])or 0 end
if #Bau.all>=150 then break end
local e=make(f[1],{x=v[2],y=v[3],z=v[4]})
if e then
settle({e=e,model=f[1],at={x=v[2],y=v[3],z=v[4]},rot={x=v[5],y=v[6],z=v[7]},loose=v[8]==1})
n+=1
else
bad+=1
end
end
note(string.format("%s steht: %d Teile%s",s[1],n,bad>0 and ", " .. bad .. " gingen nicht" or ""))
end
function buildPlans()
plans:clear()
if #saved==0 then plans:info("Noch nichts gespeichert")end
for i,s in ipairs(saved)do
local p=newPage(s[1])
p:action("Aufbauen",function()loadPlan(s)end)
p:action("Hinteleportieren",function()
local f=string.split(s[2]," ")
travel(tonumber(f[2])+4,tonumber(f[3])+4,tonumber(f[4])+1.5)
end)
p:action("Löschen",function()
table.remove(saved,table.find(saved,s))
store.set("bauten",saved)
buildPlans()
if current()==p then table.remove(menu.stack)end
note(s[1] .. " gelöscht")
end)
plans:link(s[1],p)
end
end
local function buildBau()
home_:clear()
home_:head("Teile")
if not vise.exports.has("neon.bau")then home_:info("neon-waffen.luau fehlt oder ist zu alt")else
local page=nil
for line in string.gmatch(vise.exports.call("neon.bau"),"[^\n]+")do
if string.sub(line,1,1)=="#" then
page=newPage(string.sub(line,2))
home_:link(page.title,page)
else
local label,model=string.match(line,"^(.-)=(.+)$")
push(page,{kind="action",label=label,model=model,lot=lot,try=try,keep=keep_})
end
end
end
home_:head("Bauen")
home_:toggle("Teile sind lose",Bau.loose,function(on)Bau.loose=on end)
home_:choice("Reichweite",{"10 m","25 m","50 m","100 m"},2,function(i)Bau.dist=({10,25,50,100})[i] end)
home_:action("Letztes Teil entfernen",function()
drop(#Bau.all)
note(#Bau.all .. " Teile stehen noch")
end)
home_:action("Teil im Visier entfernen",function()
local _,e=aimRay(120)
for i,x in ipairs(Bau.all)do
if x.e==e then
drop(i)
return note("Entfernt")
end
end
note("Schau genau auf ein Teil, das du gebaut hast")
end)
home_:action("Alles abbauen",function()
Bau.clear()
note("Alles abgebaut")
end)
home_:head("Speichern")
home_:action("Bau speichern",savePlan)
home_:link("Meine Bauten",plans)
buildPlans()
end
local bauReady=false
home_.enter=function()
if bauReady then return end
bauReady=vise.exports.has("neon.bau")
buildBau()
end
function Bau.frame(dt)
local st=Live.lot==lot and Live.state
if not st or not st.e or not there(st.e)then return end
if not ask then
local function key(a,b)return(input.is_down(a)and 1 or 0)-(input.is_down(b)and 1 or 0)end
local fast=input.is_down("SHIFT")and 3 or 1
Bau.turn+=key("Q","E")*1.2*fast*dt
Bau.lift=math.clamp(Bau.lift+key("R","F")*1.5*fast*dt,-10,60)
Bau.tilt=math.clamp(Bau.tilt+key("T","G")*0.8*dt,-1.5,1.5)
if input.just_pressed("C")then Bau.turn,Bau.lift,Bau.tilt=0,0,0 end
end
local at,_,far=aimRay(Bau.dist+5)
local _,_,r=eyes()
at=at or far
local low=st.size and st.size.mid.z - st.size.s.z/2 or 0
st.rot={x=Bau.tilt,y=0,z=r.z+Bau.turn}
st.at={x=at.x,y=at.y,z=at.z - low+Bau.lift}
put(st.e,st.at)
N("bG",st.e,st.rot,2,true)
N("b3",st.e,math.floor(140+30*math.sin(now/260)),false)
local wide=st.size and math.max(st.size.s.x,st.size.s.y)/2+0.3 or 1.5
hud.holo={Show.ring(st.at,math.min(wide,12),at.z+0.1),Show.ring(st.at,math.min(wide,12),at.z+(st.size and st.size.s.z or 1))}
end
local Grav={on=false,dist=8,force=45}
local function letGo(throw)
local e=Grav.e
Grav.e=nil
if not there(e)then return end
N("bB",e,true)
if throw then
local _,d=eyes()
Grav.push={e=e,till=now+180,x=d.x*Grav.force,y=d.y*Grav.force,z=d.z*Grav.force+2}
end
end
local function grab()
local _,e=aimRay(80)
if not there(e)then e=aimedAt()end
if not there(e)then return note("Schau auf ein Auto, eine Person oder einen Gegenstand")end
if N("aZ",e)and N("dC",e,false,false,false)then e=N("d9",e,false)end
if not there(e)or e==me()or e==car()or isGuard(e)then return note("Das kannst du nicht greifen")end
Grav.ped=N("aZ",e)
if not Grav.ped and not N("b0",e)and not N("aY",e)then
return note("Schau auf ein Auto, eine Person oder einen Gegenstand")
end
if Grav.ped then N("dU",e,true)end
N("aL",e,false)
N("bA",e,true)
N("bB",e,false)
Grav.e,Grav.kick=e,0
end
function Grav.frame()
hud.aim=Grav.on and not Grav.e and not menu.open
local p=Grav.push
if p then
if now<p.till and there(p.e)then speedOf(p.e,p.x,p.y,p.z)else Grav.push=nil end
end
if not Grav.on then return end
if not ask then
if input.just_pressed("T")and Live.lot~=lot then
if Grav.e then letGo(true)else grab()end
elseif input.just_pressed("B")then
letGo(false)
end
end
local e=Grav.e
if not e then return end
if not there(e)then Grav.e=nil return end
if Grav.ped and now>Grav.kick and not N("dG",e)then
Grav.kick=now+600
N("aI",e,1,{x=0,y=0,z=5},{x=0,y=0,z=0},0,false,true,true,false,true)
end
local c,d=eyes()
local reach=Grav.dist+distance(c,where(me()))
local want,at=add(c,d,reach),where(e)
local v=sub(want,at)
local len=math.sqrt(v.x*v.x+v.y*v.y+v.z*v.z)*8
local k=len>60 and 480/len or 8
speedOf(e,v.x*k,v.y*k,v.z*k)
N("bP",at,60,210,255,6.0,4.0)
hud.holo={Show.ring(at,1.4,at.z - 0.5),Show.ring(at,1.4,at.z+0.7)}
end
function Play.gravity(p)
p:head("Greifen und werfen")
p:toggle("Gravity Gun",Grav.on,function(on)
Grav.on=on
if on then note("T: greifen und werfen, B: fallen lassen")else letGo(false)end
end)
p:choice("Wurfkraft",{"Sanft","Normal","Stark","Rakete"},table.find({20,45,80,160},Grav.force)or 2,function(i)Grav.force=({20,45,80,160})[i] end)
p:choice("Abstand",{"5 m","8 m","14 m","22 m"},table.find({5,8,14,22},Grav.dist)or 2,function(i)Grav.dist=({5,8,14,22})[i] end)
end
local Auto=store.get("autopilot",{speed=1,style=2})
local KMH,OWNKMH={50,80,120,160,200},{60,110,180}
local function kmh()return KMH[Auto.speed - 1] or OWNKMH[Auto.style] end
local STYLE={{786603,0.0,25000},{786468,0.5,8000},{bit32.bor(1074528293,256,512,2097152),1.0,8000}}
local function driving()local v=car()return v and N("fH",v,-1)==me()and v or nil end
local function pace()return(Auto.slow and math.min(kmh(),40)or kmh())/3.6 end
local function hurry()
N("f7",me(),pace())
end
local function roadNear(at,z)
local best,most=nil,150
for _,h in ipairs({at.z,z})do
local out,dir=buffer.create(32),buffer.create(16)
if N("d1",{x=at.x,y=at.y,z=h},out,dir,1,3.0,false)then
local n={x=buffer.readf32(out,0),y=buffer.readf32(out,4),z=buffer.readf32(out,8)}
if flat(n,at)<most then best,most=n,flat(n,at)end
end
end
return best or at
end
local function drive(v)
local s,p=STYLE[Auto.style],me()
N("dM",p,1.0)
N("dN",p,s[2])
local flags=s[1]
if not Auto.to then
N("fF",p,v,pace(),flags,false)
elseif not Auto.direct then
flags=bit32.bor(flags,0x4000000)
N("fF",p,v,pace(),flags,true)
else
N("fE",p,v,Auto.road,pace(),1,0,flags,7.5,-1.0)
end
N("f8",p,flags)
N("dO",p,s[2])
hurry()
end
local function autoOff(why)
if not Auto.car then return end
Auto.car,Auto.back,Auto.brake=nil,nil,nil
if there(me())then N("f5",me(),false,false)end
if why then note(why)end
end
local function autoOn(wander)
local v=driving()
if not v then return note("Setz dich zuerst ans Steuer")end
if not N("fL",vh.model_key(v))and not N("fK",vh.model_key(v))then
return note("Der Autopilot kann nur Autos und Motorräder")
end
if not wander and not N("cA")then return note("Setze zuerst einen Wegpunkt auf der Karte")end
local at=where(v)
Auto.to=not wander and N("cB")or nil
if Auto.to and flat(at,Auto.to)<15 then return note("Du bist schon da")end
Auto.road=Auto.to and roadNear(Auto.to,at.z)
Auto.car,Auto.since,Auto.still,Auto.tries=v,now,nil,0
Auto.slow,Auto.direct,Auto.best,Auto.bestAt=false,false,math.huge,now
drive(v)
Auto.sum,Auto.count,Auto.top=0,0,0
note(string.format("Autopilot: %s, %d km/h",({"Gemütlich","Zügig","Rasant"})[Auto.style],kmh()))
menu.open=false
end
function Auto.frame()
local v=Auto.car
if not v then return end
if driving()~=v or not alive(me())then return autoOff("Autopilot aus")end
if now - Auto.since>1000 and not menu.open and not ask then
for _,k in ipairs({"W","A","S","D","SPACE"})do
if input.is_down(k)then return autoOff("Autopilot aus, du fährst wieder selbst")end
end
end
if Auto.brake then
local s=N("aV",v)
if s<1 or now>Auto.brake then
N("g3",v,0.0,false)
return autoOff("Du bist da")
end
if now>=(Auto.nextBrake or 0)then
Auto.nextBrake=now+100
N("g3",v,s*0.8,false)
end
return
end
if Auto.back then
if now<Auto.back then return N("g3",v,-4.0,false)end
Auto.back=nil
return drive(v)
end
if now<(Auto.next or 0)then return end
Auto.next=now+250
local at,speed=where(v),N("aV",v)
Auto.sum,Auto.count,Auto.top=Auto.sum+speed*3.6,Auto.count+1,math.max(Auto.top,speed*3.6)
if Auto.count % 8==0 then hurry()end
if Auto.count==80 then
vise.log(string.format("NEON Trainer: Autopilot Fahrweise %d, Ziel %d km/h, im Schnitt %.0f, höchstens %.0f",Auto.style,kmh(),Auto.sum/80,Auto.top))
Auto.sum,Auto.count,Auto.top=0,0,0
end
if Auto.to then
local left=math.min(flat(at,Auto.to),flat(at,Auto.road))
if left<15 or left<80 and not N("cA")then
N("f5",me(),false,false)
Auto.brake=now+4000
return
end
if not N("cA")then return autoOff("Autopilot aus, der Wegpunkt ist weg")end
local w=N("cB")
if flat(w,Auto.to)>25 then
Auto.to,Auto.road,Auto.slow,Auto.direct,Auto.best,Auto.bestAt=w,roadNear(w,at.z),false,false,math.huge,now
return drive(v)
end
if left<Auto.best - 25 then Auto.best,Auto.bestAt=left,now end
if not Auto.direct and(now - Auto.bestAt>45000 or left<200 and left>Auto.best+60)then
Auto.direct=true
return drive(v)
end
if not Auto.slow and left<math.max(80,(kmh()/3.6)^ 2/9)then
Auto.slow=true
hurry()
end
end
if speed>0.5 then Auto.still=nil return end
Auto.still=Auto.still or now
if now - Auto.still>STYLE[Auto.style][3] then
Auto.still,Auto.tries=nil,Auto.tries+1
if Auto.tries>6 then return autoOff("Der Autopilot kommt hier nicht weiter")end
Auto.back=now+1500
end
end
local Drift={on=false,how=2,best=store.get("drift",0),chain=0,held=0}
local function driftOff()
if there(Drift.car)then
N("gC",Drift.car,false)
N("fV",Drift.car,POWER[S.power])
end
Drift.car,Drift.loose,hud.game=nil,nil,nil
end
local function bank()
local n=math.floor(Drift.chain)
if n>=200 then
if n>Drift.best then
Drift.best=n
store.set("drift",n)
note("Neuer Drift-Rekord: " .. n)
else
note("Drift: " .. n .. " Punkte")
end
end
Drift.chain,Drift.held=0,0
end
function Drift.frame(dt)
if not Drift.on then return end
local v=driving()
if v~=Drift.car then
Drift.at=nil
bank()
driftOff()
Drift.car=v
end
if not v or Auto.car then return end
local at,f,s=where(v),N("aO",v),N("aV",v)
local m=Drift.at and sub(at,Drift.at)or{x=0,y=0}
Drift.at=at
local way=math.sqrt(m.x*m.x+m.y*m.y)
local ahead_=way>0.02 and(m.x*f.x+m.y*f.y)/way or 0
local angle=s>4 and ahead_>0 and math.deg(math.acos(math.clamp(ahead_/math.max(math.sqrt(f.x*f.x+f.y*f.y),0.01),-1,1)))or 0
local steer=input.is_down("A")or input.is_down("D")or math.abs(input.pad_axis("LX"))>0.35
local pull=input.is_down("SPACE")or input.pad_is_down("RB")
local loose=s>5 and(Drift.how==3 or pull or angle>9 or Drift.how==2 and steer and s>11)
if angle>65 and not pull then loose=false end
if loose~=Drift.loose then
Drift.loose=loose
N("gC",v,loose)
end
N("fV",v,math.max(POWER[S.power],loose and 1.8 or 1.2))
if Drift.speed and Drift.speed - s>9 and Drift.chain>0 then
note("Verloren: " .. math.floor(Drift.chain).. " Punkte")
Drift.chain,Drift.held=0,0
end
Drift.speed=s
if angle>12 and angle<100 and s>6 then
Drift.held+=dt
Drift.chain+=angle*s*dt*0.35*math.min(1+math.floor(Drift.held/3),5)
Drift.till=now+1500
elseif Drift.chain>0 and now>(Drift.till or 0)then
bank()
end
hud.game={"DRIFT",tostring(math.floor(Drift.chain)),string.format("x%d     %d°     Rekord %d",math.min(1+math.floor(Drift.held/3),5),math.floor(angle),Drift.best),math.min(angle/60,1)}
end
local auto_=newPage("Autopilot und Drift")
auto_:head("Autopilot")
auto_:action("Zum Wegpunkt fahren",function()autoOn(false)end)
auto_:action("Einfach herumfahren",function()autoOn(true)end)
auto_:action("Autopilot aus",function()autoOff("Autopilot aus")end)
local function keepAuto()store.set("autopilot",{speed=Auto.speed,style=Auto.style})end
auto_:choice("Fahrweise",{"Gemütlich (60)","Zügig (110)","Rasant (180)"},Auto.style,function(i)
Auto.style,Auto.speed=i,1
for _,x in ipairs(auto_.items)do
if x.label=="Tempo" then x.value=1 end
end
keepAuto()
if Auto.car then drive(Auto.car)end
end)
auto_:choice("Tempo",{"Passend zur Fahrweise","50 km/h","80 km/h","120 km/h","160 km/h","200 km/h"},Auto.speed,function(i)
Auto.speed=i
keepAuto()
if Auto.car then hurry()end
end)
auto_:head("Drift")
auto_:toggle("Drift-Modus",Drift.on,function(on)
Drift.on=on
if not on then
bank()
driftOff()
end
end)
auto_:choice("Wie rutschig",{"Nur mit Handbremse","Normal","Wie auf Eis"},Drift.how,function(i)Drift.how=i end)
auto_:action("Drift-Rekord löschen",function()
Drift.best=0
store.set("drift",0)
end)
local Zom={all={},best=store.get("zombies",{0,0}),night=true,size=2}
local function unarm(e)
for class=1,3 do N("i7",e,class)end
local fists=N("i4",e)
if fists and fists~=0 then N("i0",e,fists,true,0,false,false,0)end
end
local function turnZombie(e,mine)
unarm(e)
N("b4",e,true,true)
N("dK",e,true)
N("dW",e,46,true)
N("dW",e,5,true)
fight(e,me())
table.insert(Zom.all,{e=e,mine=mine})
end
local function stopZombies(text)
if not Zom.on then return end
Zom.on,hud.game=false,nil
for _,z in ipairs(Zom.all)do
if there(z.e)then
if z.mine then vh.delete_entity(z.e)else
N("dK",z.e,false)
N("f5",z.e,false,false)
N("b5",handleBuffer(z.e))
end
end
end
Zom.all={}
if not S.never then N("c9",me(),false)end
if Zom.sky then
Zom.sky=nil
N("cD")
N("aH",Zom.hour or 12,0,0,false)
end
if Zom.points>Zom.best[1] then
Zom.best={Zom.points,Zom.wave}
store.set("zombies",Zom.best)
text=(text or "Zombies aus").. ", neuer Rekord"
end
note(string.format("%s: Welle %d, %d Punkte",text or "Zombies aus",Zom.wave,Zom.points))
end
local function nextWave()
Zom.wave+=1
Zom.left=({4,6,10})[Zom.size]+Zom.wave*2
Zom.pause=now+4000
N("i6",me())
note("Welle " .. Zom.wave .. " kommt, Munition ist voll")
end
local function startZombies()
if Zom.on then return end
if N("hF")then return note("Nicht in einer Mission")end
if not alive(me())then return end
Zom.on,Zom.wave,Zom.points,Zom.all,Zom.making=true,0,0,{},false
if Zom.night then
Zom.sky,Zom.hour=true,N("aF")
N("aH",23,0,0,false)
N("cK",vise.joaat("fog"),true,true,false,0.0,2,false)
end
if S.god then note("Unsterblich ist an, so kannst du nicht verlieren")end
menu.open=false
nextWave()
end
local function newZombie()
local c=where(me())
for _=1,6 do
local a,r=math.random()*6.2832,22+math.random()*18
local x,y=c.x+math.cos(a)*r,c.y+math.sin(a)*r
local at=ray({x=x,y=y,z=c.z+12},{x=x,y=y,z=c.z - 12},me())
if at then
local g=D.peds[math.random(2)]
local key=g[1] and vh.find_model(g[math.random(#g)])
local e=key and vh.spawn_ped(key,{x=x,y=y,z=at.z+1},a+math.pi/2)
if e then
if not Zom.on then return vh.delete_entity(e)end
N("bI",e,true)
return turnZombie(e,true)
end
end
end
end
function Zom.frame()
if not Zom.on then return end
for _,z in ipairs(Zom.all)do
if not z.dead then N("e2",z.e,math.min(0.95+Zom.wave*0.04,1.4))end
end
hud.game={"WELLE " .. Zom.wave,tostring(Zom.points),string.format("Noch %d Zombies     Rekord %d",Zom.left+Zom.alive,Zom.best[1]),nil}
end
Zom.alive=0
function Zom.slow()
if not Zom.on then return end
if not alive(me())then return stopZombies("Die Zombies haben gewonnen")end
N("eE",me())
N("c9",me(),true)
local c,n=where(me()),0
for i=#Zom.all,1,-1 do
local z=Zom.all[i]
if not there(z.e)then
table.remove(Zom.all,i)
if not z.dead then Zom.left+=1 end
elseif z.dead then
if now - z.dead>8000 then
if z.mine then vh.delete_entity(z.e)end
table.remove(Zom.all,i)
end
elseif not alive(z.e)then
z.dead=now
Zom.points+=10*Zom.wave
elseif distance(where(z.e),c)>90 then
if z.mine then vh.delete_entity(z.e)end
table.remove(Zom.all,i)
Zom.left+=1
else
n+=1
unarm(z.e)
if not N("dD",z.e,me())then fight(z.e,me())end
end
end
Zom.alive=n
if now<Zom.pause then return end
if Zom.left<=0 then
if n==0 then nextWave()end
return
end
if n>=18 or Zom.making then return end
for _,x in ipairs(More.around(c,45,0))do
if Zom.left>0 and n<18 and alive(x.e)and not N("dC",x.e,false,false,false)and More.ambient(x.e)then
local known=false
for _,z in ipairs(Zom.all)do known=known or z.e==x.e end
if not known then
turnZombie(x.e,false)
Zom.left -=1
n+=1
end
end
end
if Zom.left>0 and n<18 then
Zom.making=true
later(function()
for _=1,math.min(Zom.left,3)do
if not Zom.on then break end
Zom.left -=1
local before=#Zom.all
newZombie()
if #Zom.all==before then Zom.left+=1 end
end
Zom.making=false
end)
end
end
local zomPage=newPage("Zombie-Modus")
zomPage:info("Passanten greifen dich in Wellen an, nur mit Fäusten")
zomPage:action("Zombies starten",startZombies)
zomPage:action("Zombies beenden",function()stopZombies()end)
zomPage:choice("Wie viele",{"Wenige","Normal","Viele"},Zom.size,function(i)Zom.size=i end)
zomPage:toggle("Nacht und Nebel",Zom.night,function(on)Zom.night=on end)
zomPage:action("Rekord anzeigen",function()note(string.format("Rekord: %d Punkte, Welle %d",Zom.best[1],Zom.best[2]))end)
local Path={points={},sec=3,loop=false}
local rides=store.get("fahrten",{})
Play.path=newPage("Kamerafahrten")
local function near(a,b)return b+(a - b+math.pi)%(2*math.pi)- math.pi end
function Path.add()
if not shot.cam then return note("Starte zuerst die Freie Kamera")end
if #Path.points>=30 then return note("Mehr als 30 Punkte gehen nicht")end
local r,before=shot.rot,Path.points[#Path.points]
table.insert(Path.points,{shot.at.x,shot.at.y,shot.at.z,r.x,r.y,before and near(r.z,before[6])or r.z,shot.fov})
note("Punkt " .. #Path.points .. " gesetzt")
end
function Path.undo()
if table.remove(Path.points)then note(#Path.points .. " Punkte übrig")end
end
function Path.play()
if #Path.points<2 then return note("Setz zuerst mindestens zwei Punkte")end
if not shot.cam then
camOn()
if not shot.cam then return end
end
shot.play,menu.open={t=0},false
end
local function curve(t)
local p,n=Path.points,#Path.points
local i=math.clamp(math.floor(t)+1,1,n - 1)
local u,out=math.clamp(t -(i - 1),0,1),{}
local a,b,c,d=p[math.max(i - 1,1)],p[i],p[i+1],p[math.min(i+2,n)]
for k=1,7 do
out[k]=0.5*(2*b[k]+(c[k] - a[k])*u+(2*a[k] - 5*b[k]+4*c[k] - d[k])*u*u+(3*b[k] - a[k] - 3*c[k]+d[k])*u*u*u)
end
return out
end
function Play.ride(dt)
local r=shot.play
if not r then return false end
if input.just_pressed("BACK")or #Path.points<2 then
shot.play=nil
return false
end
r.t+=dt/(Path.sec*(#Path.points - 1))
if r.t>=1 then
if not Path.loop then
shot.play=nil
note("Kamerafahrt fertig")
return false
end
r.t=0
end
local soft=Path.loop and r.t or r.t*r.t*(3 - 2*r.t)
local x=curve(soft*(#Path.points - 1))
shot.at,shot.rot,shot.fov={x=x[1],y=x[2],z=x[3]},{x=x[4],y=x[5],z=x[6]},x[7]
shot.look,shot.v=N("a8",2),{x=0,y=0,z=0}
return true
end
local buildPath
function Play.keys()
if input.just_pressed("V")then Path.add()buildPath()end
if input.just_pressed("N")then Path.undo()buildPath()end
if input.just_pressed("B")then Path.play()end
end
local bx,by=buffer.create(16),buffer.create(16)
function Path.frame()
hud.marks=nil
if not shot.cam or shot.play or not shot.hints or #Path.points==0 then return end
hud.marks={}
for i,q in ipairs(Path.points)do
if N("bQ",{x=q[1],y=q[2],z=q[3]},bx,by)then
table.insert(hud.marks,{buffer.readf32(bx,0),buffer.readf32(by,0),i})
end
end
end
function buildPath()
local p=Play.path
p:clear()
p:info(#Path.points .. " Punkte gesetzt")
p:action("Punkt hier setzen",function()Path.add()buildPath()end)
p:action("Letzten Punkt löschen",function()Path.undo()buildPath()end)
p:action("Fahrt abspielen",Path.play)
local names={}
for i=1,15 do names[i]=i .. " s" end
p:choice("Zeit von Punkt zu Punkt",names,Path.sec,function(i)Path.sec=i end)
p:toggle("Immer wieder von vorn",Path.loop,function(on)Path.loop=on end)
p:action("Alle Punkte löschen",function()Path.points={}buildPath()end)
p:head("Gespeichert")
p:action("Fahrt speichern",function()
if #Path.points<2 then return note("Setz zuerst mindestens zwei Punkte")end
if #rides>=20 then return note("Mehr als 20 Fahrten gehen nicht")end
askText("Name der Fahrt","Fahrt " ..(#rides+1),function(text)
table.insert(rides,{text,Path.points,Path.sec})
store.set("fahrten",rides)
buildPath()
note(text .. " gespeichert")
end)
end)
if #rides>0 then
p:action("Letzte gespeicherte Fahrt löschen",function()
table.remove(rides)
store.set("fahrten",rides)
buildPath()
end)
end
for _,r in ipairs(rides)do
p:action(r[1],function()
Path.points,Path.sec=table.clone(r[2]),r[3]
buildPath()
Path.play()
end)
end
end
Play.path.enter=buildPath
buildPath()
function Play.frame()
local dt=step()
if hud.stage then return end
Bau.frame(dt)
Grav.frame()
Auto.frame()
Drift.frame(dt)
Zom.frame()
Path.frame()
Play.rideFrame()
end
function Play.slow()Zom.slow()end
function Play.off()
letGo(false)
Grav.on=false
autoOff()
Drift.on=false
driftOff()
stopZombies()
shot.play=nil
Play.rideOff()
end
function Play.unload()Bau.clear()Play.rideOff(true)end
table.insert(home.items,6,{kind="link",label="Autopilot und Drift",page=auto_})
table.insert(home.items,7,{kind="link",label="Bau-Modus",page=home_})
table.insert(home.items,8,{kind="link",label="Zombie-Modus",page=zomPage})
end
addPlay()
function Play.addRide()
local shot,sizeOf,ray=Studio.shot,Studio.sizeOf,Play.ray
local function speedOf(v)return N("aV",v)end
local C=store.get("fahrkamera",{dist=2,fast=true})
local OWN={
{"Entfernung","far",0,0.5,61,15,"%.1f m"},{"Höhe","up",-0.5,0.25,43,9,"%.2f m"},{"Zur Seite","side",-5,0.25,41,21,"%+.2f m"},
{"Neigung","tilt",-40,2,41,21,"%d Grad"},{"Zoom","zoom",0.5,0.1,46,6,"%.1f-fach"},
}
C.own=C.own or{}
local function own(i)return OWN[i][3]+OWN[i][4]*((C.own[OWN[i][2]] or OWN[i][6])- 1)end
local mode,cam,held,last,pos,look,spin,spot=C.mode or 1,nil,nil,0,nil,nil,0,nil
local VIEWS={"Vom Spiel","Tief dahinter","Weit dahinter","Stoßstange","Motorhaube","Dach","Vorderrad","Hubschrauber","Drohne","Kino am Straßenrand","Eigene Kamera"}
local FAR={0.75,1,1.4}
local page_=newPage("Fahrkamera")
local function camOff(quick)
if not cam then return end
N("aA",false,true,quick and 0 or 250,true,false,0)
N("aB",cam,false)
N("a3",cam,false)
cam,held,pos,look,spot=nil,nil,nil,nil,nil
end
local function toward(from,to)
local x,y,z=to.x - from.x,to.y - from.y,to.z - from.z
return{x=math.atan2(z,math.max(math.sqrt(x*x+y*y),0.01)),y=0,z=math.atan2(-x,y)}
end
local function soft(a,b,k)return{x=a.x+(b.x - a.x)*k,y=a.y+(b.y - a.y)*k,z=a.z+(b.z - a.z)*k}end
local function view(v,dt)
local size=sizeOf(vh.model_key(v))or{mid={x=0,y=0,z=0},s={x=2,y=4.8,z=1.5}}
local s,mid,at,speed=size.s,size.mid,where(v),speedOf(v)
local far,fov=FAR[C.dist],50+(C.fast and math.min(speed/60,1)*16 or 0)
if mode==11 then
local r=C.still and{x=0,z=N("aU",v,2).z}or N("a8",2)
local dir,side={x=-math.sin(r.z)*math.cos(r.x),y=math.cos(r.z)*math.cos(r.x),z=math.sin(r.x)},own(3)
local eye={x=at.x,y=at.y,z=at.z+own(2)}
local long=own(1)
local to={x=eye.x - dir.x*long+math.cos(r.z)*side,y=eye.y - dir.y*long+math.sin(r.z)*side,z=eye.z - dir.z*long}
local wall=long>1 and ray(eye,to,v)
if wall then to=soft(wall,eye,0.12)end
return to,{x=math.clamp(r.x+math.rad(own(4)),-1.5,1.5),y=0,z=r.z},math.deg(2*math.atan(math.tan(math.rad(fov/2))/own(5)))
elseif mode<=3 then
local r,low=N("a8",2),mode==2
local pitch=math.clamp(low and r.x*0.6+0.06 or r.x - 0.06,-0.9,low and 0.12 or 0.3)
local d={x=-math.sin(r.z)*math.cos(pitch),y=math.cos(r.z)*math.cos(pitch),z=math.sin(pitch)}
local eye={x=at.x,y=at.y,z=at.z+(low and 0.45 or 1.6)}
local long=s.y/2+(low and 2.6 or 8)*far
local to={x=eye.x - d.x*long,y=eye.y - d.y*long,z=eye.z - d.z*long}
local wall=ray(eye,to,v)
if wall then to=soft(wall,eye,0.12)end
return to,{x=pitch,y=0,z=r.z},fov
elseif mode<=7 then
local o=({{0,0.52,-0.12},{0,0.2,0.32},{0,-0.08,0.68},{-0.8,-0.02,-0.08}})[mode - 3]
local r=N("aU",v,2)
local off={x=mid.x+o[1]*s.x,y=mid.y+o[2]*s.y,z=mid.z+o[3]*s.z}
return nil,{x=r.x,y=r.y,z=r.z -(mode==7 and 0.1 or 0)},fov+8,off
end
local f=N("aO",v)
local goal
if mode==8 then
spin+=dt*0.12
goal,fov={x=at.x+math.cos(spin)*20*far,y=at.y+math.sin(spin)*20*far,z=at.z+30*far},42
elseif mode==9 then
goal,fov={x=at.x - f.x*11*far,y=at.y - f.y*11*far,z=at.z+5.5*far},60
else
if not spot or distance(spot,at)>30+speed*3.2 or now>spot.till then
local lead,side=8+speed*1.8,math.random(2)==1 and 6 or -6
local x,y=at.x+f.x*lead+f.y*side,at.y+f.y*lead - f.x*side
local ground=ray({x=x,y=y,z=at.z+12},{x=x,y=y,z=at.z - 15},v)
spot={x=x,y=y,z=(ground and ground.z or at.z - 0.5)+1.3,till=now+9000}
pos=spot
end
look=look and soft(look,at,1 - math.exp(-12*dt))or at
return spot,toward(spot,look),math.clamp(70 - distance(spot,at)*0.8,24,60)
end
pos=pos and distance(pos,goal)<120 and soft(pos,goal,1 - math.exp(-(mode==9 and 2.4 or 4)*dt))or goal
look=look and distance(look,at)<120 and soft(look,at,1 - math.exp(-9*dt))or at
local wall=mode==9 and ray({x=at.x,y=at.y,z=at.z+1.5},pos,v)
local from=wall and soft(wall,at,0.1)or pos
return from,toward(from,look),fov
end
local attached=nil
local function camFrame()
local v=mode>1 and car()or nil
if not v or shot.cam or live.noclip or hud.stage or not alive(me())then return camOff(shot.cam~=nil)end
if cam and(held~=v or not N("a5",cam))then camOff(true)end
local dt=math.clamp((now - last)/1000,0.001,0.1)
last=now
local at,rot,fov,off=view(v,dt)
if not cam then
cam=N("a2",vise.joaat("DEFAULT_SCRIPTED_CAMERA"),at or where(v),rot,fov,true,2)
if not cam or cam<=0 then
cam,mode=nil,1
return note("Die Kamera geht gerade nicht")
end
held,attached=v,nil
N("aB",cam,true)
N("aA",true,true,250,true,false,0)
end
if off then
if attached~=mode then N("a1",cam,v,off,true)end
attached=mode
else
if attached then N("a4",cam)end
attached=nil
N("aC",cam,at,false)
end
N("aE",cam,rot,2,false)
N("aD",cam,fov)
end
function page_.enter()
local p=page_
p:clear()
local function keepIt()store.set("fahrkamera",C)end
local function setMode(i)
if mode==i then return end
mode,C.mode,pos,look,spot=i,i,nil,nil,nil
p.items[1].value=i
if i>1 and not car()then note("Kommt, sobald du in einem Fahrzeug sitzt")end
end
p:choice("Ansicht",VIEWS,mode,function(i)setMode(i)keepIt()end)
p:toggle("Tempo-Effekt",C.fast,function(on)C.fast=on keepIt()end)
p:head("Eigene Kamera")
for n,o in ipairs(OWN)do
local steps={}
for i=1,o[5] do steps[i]=string.gsub(string.gsub(string.format(o[7],o[3]+o[4]*(i - 1)),"%+0%.00","0"),"%.",",")end
p:choice(o[1],steps,C.own[o[2]] or o[6],function(i)
C.own[o[2]]=i
setMode(11)
keepIt()
end)
p.items[#p.items].bar=true
end
p:toggle("Mit der Maus umsehen",not C.still,function(on)
C.still=not on
setMode(11)
keepIt()
end)
p:action("Eigene Kamera zurücksetzen",function()
C.own,C.still={},nil
setMode(11)
keepIt()
page_.enter()
end)
p:head("Fertige Ansichten")
p:choice("Wie weit weg",{"Nah","Normal","Weit"},C.dist,function(i)C.dist=i keepIt()end)
end
page_.enter()
Play.rideFrame=camFrame
function Play.rideOff(unload)
camOff()
if unload then return end
mode,C.mode=1,1
store.set("fahrkamera",C)
page_.enter()
end
table.insert(home.items,7,{kind="link",label="Fahrkamera",page=page_})
end
Play.addRide()
local Upd=(function()
local VERSION="3.5"
local page,seen,row=newPage("Updates"),nil,nil
local function state()
if not vise.exports.has("neon.update")then return "fehlt","","" end
return vise.exports.call("neon.update")
end
local function later_(v)
local a,b=string.split(v,"."),string.split(VERSION,".")
for i=1,math.max(#a,#b)do
local x,y=tonumber(a[i])or 0,tonumber(b[i])or 0
if x~=y then return x>y end
end
return false
end
local function wish(v)
note("Update " .. v .. " wird geladen ...")
store.set("updatewunsch",v)
end
local function build()
page:clear()
local what,v,text=state()
page:info("Installiert: NEON Trainer " .. VERSION)
if(what=="neu" or what=="fehler")and later_(v)then
page:action("Update " .. v .. " installieren",function()wish(v)end)
elseif what=="zip" and later_(v)then
page:info("Update " .. v .. " gibt es, dafür brauchst du die neue ZIP")
elseif what=="aktuell" or what=="fertig" then
page:info("Das ist die neueste Version")
elseif what=="offline" then
page:info("GitHub war beim Spielstart nicht erreichbar")
elseif what=="fehlt" then
page:info("neon-update.asi fehlt im Ordner plugins")
else
page:info("Schaut gerade nach ...")
end
if text~="" and what~="offline" then page:info("Neu: " .. text)end
page:toggle("Beim Spielstart selbst installieren",store.get("updateauto",true),function(on)store.set("updateauto",on)end)
end
page.enter=build
More.updates=page
local function sign(v)
if row then
local i=table.find(home.items,row)
if i then
table.remove(home.items,i)
home.at=math.max(home.at - 1,1)
end
row=nil
end
if v then
row={kind="action",label="Update " .. v .. " installieren",fn=function()wish(v)end}
table.insert(home.items,1,row)
home.at+=1
end
end
local function slow()
local what,v,text=state()
if seen==what .. v then return end
seen=what .. v
local new=what~="fehlt" and v~="" and later_(v)
sign((what=="neu" or what=="fehler")and new and v or nil)
if what=="neu" and new then note("Update " .. v .. " verfügbar")
elseif what=="zip" and new then note("Update " .. v .. " verfügbar, hol dir die neue ZIP")
elseif what=="fehler" and new then
store.set("updatewunsch","")
note("Update " .. v .. " ließ sich nicht laden")
elseif what=="fertig" and v==VERSION and store.get("updatezuletzt","")~=v then
store.set("updatezuletzt",v)
store.set("updatewunsch","")
note("Update " .. v .. " ist installiert")
if text~="" then note("Neu: " .. text)end
end
if current()==page then build()end
end
return{page=page,slow=slow}
end)()
local jumped=false
local function shots()
if not N("dH",me())then return end
local e=aimedAt()
if not e or isGuard(e)then return end
if S.onehit and N("aZ",e)then N("bD",e,0,me(),false,false)end
if S.explosive then N("bL",where(e),2,1.0,true,false,0.5)end
More.shot(e)
end
local function everyFrame()
local p=me()
if not p then return end
if live.noclip then fly()end
if RUN[S.run]~=1.0 then N("e2",p,RUN[S.run])end
if S.never then
N("eE",p)
N("c9",p,true)
end
if S.jump then
local jumping=N("dE",p)
if jumping and not jumped then
local f=N("aO",p)
N("bH",p,{x=f.x*8,y=f.y*8,z=16})
end
jumped=jumping
end
if S.explosive or S.onehit or S.gun~=1 then shots()end
if S.power~=1 then
local v=car()
if v then N("fV",v,POWER[S.power])end
end
More.crowdFrame()
if S.flee then N("eL",p)end
if live.slow~=1 then N("cJ",SPEED[live.slow])end
More.frame(p)
Studio.frame()
Show.frame()
Gfx.fast.frame()
Gfx.frame()
Play.frame()
show()
end
local function twiceASecond()
local p=me()
if not p then return end
if S.god then
N("bE",p,true)
N("b6",p,false)
end
if S.never then
if not maxStars then
local most=N("eG")
maxStars=most>0 and most or 5
end
N("eN",0)
end
if S.police then N("eQ",p,true)end
if S.ignore then N("eM",p,true)end
if S.ragdoll then N("dU",p,false)end
if S.invisible then N("bI",p,false)end
if S.ammo then N("iA",p,true)end
if S.noCops then N("dL",false)end
local v=car()
if S.carGod then
if godCar and not(godCar==v)then OFF.carGod()end
if v then
godCar=v
N("bE",v,true)
N("fU",v,false)
N("gD",v,false)
end
end
if S.carFix and v then fix(v)end
if v then Tune.keep(v)end
More.slow(p,v)
Studio.slow(p)
Arms.slow(p)
More.hold()
Play.slow()
Upd.slow()
lookAfterGuards()
end
local function release()
for key,f in pairs(OFF)do
if S[key] then f()end
end
if RUN[S.run]~=1.0 then N("e2",me(),1.0)end
local v=car()
if S.power~=1 and v then N("fV",v,0.0)end
setNoclip(false)
More.off()
Play.off()
Studio.off()
if live.slow~=1 then setSpeed(1)end
if live.gravity~=1 then N("cX",0)end
if live.clock then N("aG",false,false)end
live.gravity,live.clock=1,false
end
local function buildAll()
buildPlayer()buildWeapons()buildCars()buildMyCar()Tune.build()buildGuards()buildTravel()buildWorld()buildScreen()More.build()Studio.build()
end
More.rebuild=buildScreen
home:action("Suchen",More.search)
home:action("Alle Schalter aus",function()
release()
for k,v in pairs(S)do
if type(v)=="boolean" and k~="glow" and k~="anim" and k~="preview" then S[k]=false end
end
S.getIn,S.run,S.power,S.traffic,S.people,S.gun,S.aimslow=true,1,1,3,3,1,1
keep()
Gfx.off()
Gfx.fast.off()
buildAll()
note("Alles aus")
end)
home:info("Nur für den Story-Modus")
buildAll()
table.insert(home.items,5,{kind="link",label="Tuning",page=Tune.page})
P.peds:info("Wird geladen ...")
later(function()
for _=1,100 do
if vise.exports.has("neon.namen")then break end
WAIT(100)
end
for i=1,vise.exports.has("neon.hilfe")and 9 or 0 do
for label,text in string.gmatch(vise.exports.call("neon.hilfe",i)or "","([^\t]+)\t([^\n]+)\n")do help[label]=text end
end
if not vise.exports.has("neon.namen")then
P.peds:clear()
P.peds:info("neon-kleidung.luau fehlt im Ordner scripts")
P.morph:info("neon-kleidung.luau fehlt im Ordner scripts")
note("neon-kleidung.luau fehlt im Ordner scripts")
return Tune.named()
end
local packed,size="",0
for n=1,99 do
local piece,all=vise.exports.call("neon.namen",n)
if piece=="" then break end
packed,size=packed .. piece,all
end
local index,bit="",1
while vise.exports.has("neon.index")do
local piece=vise.exports.call("neon.index",bit)
if piece=="" then break end
index,bit=index .. piece,bit+1
end
if index=="" then vise.log("NEON Trainer: neon-waffen.luau fehlt oder ist zu alt, darum fehlen Teile-Namen")end
local parts=string.split(inflate(packed,size),"\f")
local list,at=string.split(parts[1],"\n"),1
if index=="" then list={}end
for i,name in ipairs(list)do
local count=num(index,at,1)
at+=1
if count==88 then
count=num(index,at,2)
at+=2
end
for _=1,count do
partNames[num(index,at,3)]=name
at+=3
end
if i % 500==0 then WAIT(0)end
end
list,at=string.split(parts[2],"\n"),0
for _,g in ipairs(D.peds)do
for i=1,g.count do
g[i]=list[at+i]
kinds[g[i] ]="ped"
end
at+=g.count
end
WAIT(0)
P.peds:clear()
buildPeds()
WAIT(0)
Studio.people()
forget()
WAIT(0)
Tune.named()
vise.log("NEON Trainer: Teile- und Personenliste bereit")
end)
buildMoney()buildNpc()buildSpots()
local function flip()
setNoclip(not live.noclip)
buildTravel()
note(live.noclip and "No-Clip an" or "No-Clip aus")
end
local function guarded(fn)
local ok,why=pcall(fn)
if not ok then
vise.log("NEON Trainer: " .. tostring(why))
note("Das ging schief, Näheres steht in vise.log")
end
end
local half=0
vh.work={sum=0,count=0,most=0}
local early=false
vise.on_tick(function(dt)
now+=dt*1000
while toasts[1] and toasts[1].till<now do table.remove(toasts,1)end
if not me()then
if input.just_pressed(KEY_MENU)then
ding.play()
early=not early
note(early and "Trainer öffnet sich gleich ..." or "Trainer bleibt zu")
end
return
end
if early then
early=false
if not menu.open then
menu.open,menu.since=true,now
if #menu.stack==0 then menu.stack={home}end
end
end
guarded(steer)
if not ask and input.just_pressed(KEY_NOCLIP)then guarded(flip)end
local from=vise.time.clock()
guarded(everyFrame)
local work=vh.work
local took=(vise.time.clock()- from)*1000
work.sum,work.count,work.most=work.sum+took,work.count+1,math.max(work.most,took)
if work.count==3000 then
vise.log(string.format("NEON Trainer: braucht %.1f ms pro Bild, höchstens %.1f ms",work.sum/work.count,work.most))
work.sum,work.count,work.most=0,0,0
end
half+=dt
if half>=0.5 then
half=0
guarded(twiceASecond)
end
end)
vise.on_tick(function()
while true do
local job=table.remove(jobs,1)
if type(job)=="table" then
guarded(function()Live.keep(job)end)
elseif job then
guarded(Live.drop)
guarded(job)
else
guarded(Live.step)
end
WAIT(0)
end
end)
vise.on_unload(function(reason)
if reason=="shutdown" then return end
guarded(Live.drop)
Studio.off(true)
if undo then undo()end
release()
Gfx.fast.stop()
Gfx.stop()
Play.unload()
dismiss()
end)
vise.log("NEON Trainer geladen. Pos1 öffnet das Menü")
-- Lizenz der Daten aus ViceHook und Kerosene. Kerosene: Copyright (c) 2026 ACDevkit and the Kerosene
-- contributors (https://github.com/ACDevkit/Kerosene, https://kerosene.gg), gleiche Bedingungen. ViceHook:
-- MIT License
--
-- Copyright (c) 2026 Ethan Aldrich
--
-- Permission is hereby granted, free of charge, to any person obtaining a copy
-- of this software and associated documentation files (the "Software"), to deal
-- in the Software without restriction, including without limitation the rights
-- to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
-- copies of the Software, and to permit persons to whom the Software is
-- furnished to do so, subject to the following conditions:
--
-- The above copyright notice and this permission notice shall be included in all
-- copies or substantial portions of the Software.
--
-- THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
-- IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
-- FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
-- AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
-- LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
-- OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
-- SOFTWARE.
