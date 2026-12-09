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
	
	$pemText:=PEM From P12 ($p12;$pemData;$tPassword;3)

	  // Option 4 adds the certificate itself, as PEM, before the private key.
	  // 5 is the certificate, the private key, then the other certificates (the chain).
	$certText:=PEM From P12 ($p12;$details;$tPassword;5)
	ASSERT:C1129(Position:C15("-----BEGIN CERTIFICATE-----";$certText)=1;"The output starts with the certificate")
	ASSERT:C1129(Position:C15("-----BEGIN PRIVATE KEY-----";$certText)>Position:C15("-----BEGIN CERTIFICATE-----";$certText);"The private key comes after the certificate")

	$fDoc:=Create document:C266("")
	If (OK=1)
		CLOSE DOCUMENT:C267($fDoc)
		BLOB TO DOCUMENT:C526(Document;$pemData)
	End if 
End if 