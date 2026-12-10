//%attributes = {}

  // Method: TEST_PEM_FROM_P12
  // Tests PEM From P12 plugin method.
  // 
  // 

  // Created by: Alistair Bates (29/7/21)
  // 

  // Parameters
  // ----------------------------------------------------


C_BLOB:C604($p12;$pemData;$details)
C_TEXT:C284($tPassword)

$tPassword:="Pass-123"  // Password for the P12 file
$fDoc:=Open document:C264("")  // the P12 file

If (OK=1)
	CLOSE DOCUMENT:C267($fDoc)
	
	DOCUMENT TO BLOB:C525(Document;$p12)
	
	  // Option 0: just the private key
	$pemText:=PEM From P12 ($p12;$pemData;$tPassword;0)
	ASSERT:C1129(Position:C15("-----BEGIN ENCRYPTED PRIVATE KEY-----";$pemText)=1;"Option 0 starts with the private key")
	ASSERT:C1129(Position:C15("-----BEGIN CERTIFICATE-----";$pemText)=0;"Option 0 has no certificate")

	  // Option 2: X509_print dump, then the private key (no certificate PEM)
	$pemText:=PEM From P12 ($p12;$pemData;$tPassword;2)
	ASSERT:C1129(Position:C15("-----BEGIN ENCRYPTED PRIVATE KEY-----";$pemText)>1;"Option 2 has a dump before the private key")
	ASSERT:C1129(Position:C15("-----BEGIN CERTIFICATE-----";$pemText)=0;"Option 2 has no certificate PEM")

	  // Option 3: dump, private key, then the chain with dumps
	$pemText:=PEM From P12 ($p12;$pemData;$tPassword;3)
	ASSERT:C1129(Position:C15("-----BEGIN ENCRYPTED PRIVATE KEY-----";$pemText)>1;"Option 3 has a dump before the private key")

	  // Option 4: the certificate PEM, then the private key (no chain)
	$pemText:=PEM From P12 ($p12;$pemData;$tPassword;4)
	ASSERT:C1129(Position:C15("-----BEGIN CERTIFICATE-----";$pemText)=1;"Option 4 starts with the certificate")
	ASSERT:C1129(Position:C15("-----BEGIN ENCRYPTED PRIVATE KEY-----";$pemText)>Position:C15("-----BEGIN CERTIFICATE-----";$pemText);"Option 4: the private key comes after the certificate")

	  // Option 5: the certificate PEM, the private key, then the chain
	$certText:=PEM From P12 ($p12;$details;$tPassword;5)
	ASSERT:C1129(Position:C15("-----BEGIN CERTIFICATE-----";$certText)=1;"Option 5 starts with the certificate")
	ASSERT:C1129(Position:C15("-----BEGIN ENCRYPTED PRIVATE KEY-----";$certText)>Position:C15("-----BEGIN CERTIFICATE-----";$certText);"Option 5: the private key comes after the certificate")

	  // Option 6: the dump, the certificate PEM, then the private key
	$pemText:=PEM From P12 ($p12;$pemData;$tPassword;6)
	ASSERT:C1129(Position:C15("-----BEGIN CERTIFICATE-----";$pemText)>1;"Option 6 has a dump before the certificate")
	ASSERT:C1129(Position:C15("-----BEGIN ENCRYPTED PRIVATE KEY-----";$pemText)>Position:C15("-----BEGIN CERTIFICATE-----";$pemText);"Option 6: the private key comes after the certificate")

	  // Option 7: the dump, the certificate PEM, the private key, then the chain with dumps
	$pemText:=PEM From P12 ($p12;$pemData;$tPassword;7)
	ASSERT:C1129(Position:C15("-----BEGIN CERTIFICATE-----";$pemText)>1;"Option 7 has a dump before the certificate")
	ASSERT:C1129(Position:C15("-----BEGIN ENCRYPTED PRIVATE KEY-----";$pemText)>Position:C15("-----BEGIN CERTIFICATE-----";$pemText);"Option 7: the private key comes after the certificate")

	$fDoc:=Create document:C266("")
	If (OK=1)
		CLOSE DOCUMENT:C267($fDoc)
		BLOB TO DOCUMENT:C526(Document;$pemData)
	End if 
End if 