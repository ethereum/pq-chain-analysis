---
id: ismartcert-2fb3c222-signature-rechecked
format: 2
title: Registered certificates fail verification if their issuer takes real code
status: confirmed
severity: MEDIUM
justification: A valid certificate fails verification if its issuer's account takes real code; no upgrade path,
  and it holds no ETH.
category: voided-by-migration
pattern: PQ-15
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2fb3c22230c39496edc13c16d09f34368346ac1d'
  name: ISmartCert
  code: verified
  code_url: https://etherscan.io/address/0x2fb3c22230c39496edc13c16d09f34368346ac1d#code
  copies: 1
  upgradeable: 'no'
  admin: '0xda7713dd63500345f7a26d44d1c378285bdd1cc1'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Deploy a new notary that asks an issuer with real code through ERC-1271, and re-register certificates there.
evidence_level: source
checks:
- id: ecr
  source: '0x2fb3c22230c39496edc13c16d09f34368346ac1d'
  file: ISmartCert.sol
  line: 386
  has: return ecrecover(hash, v, r, s);
  says: recoverAddr returns ecrecover's ECDSA recovery of the hash and signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: regrec
  source: '0x2fb3c22230c39496edc13c16d09f34368346ac1d'
  file: ISmartCert.sol
  lines:
  - 99
  - 106
  has: issuer =  recoverAddr(certHash, sig);
  says: registration requires a poster, recovers the issuer from the submitted signature and requires issuer access
  for:
  - evidence-1
  - what
- id: regstore
  source: '0x2fb3c22230c39496edc13c16d09f34368346ac1d'
  file: ISmartCert.sol
  lines:
  - 117
  - 122
  has: hashes[certHash].sig = sig;
  says: registration stores the submitted signature with its date and existence flag
  for:
  - evidence-1
  - what
- id: verrec
  source: '0x2fb3c22230c39496edc13c16d09f34368346ac1d'
  file: ISmartCert.sol
  lines:
  - 253
  - 256
  has: recoverAddr(tmpCertHash, hashes[tmpCertHash].sig) != issuer
  says: verification recovers the stored signature again and returns E005 when it does not match the named issuer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: verify
  source: '0x2fb3c22230c39496edc13c16d09f34368346ac1d'
  file: ISmartCert.sol
  lines:
  - 263
  - 276
  has: function verifyCert(bytes32 certHash, bytes32 merkleHash, address issuer) public view returns (string, string)
  says: verifyCert is the public verification entry point
  for:
  - evidence-1
  - what
- id: revrec
  source: '0x2fb3c22230c39496edc13c16d09f34368346ac1d'
  file: ISmartCert.sol
  lines:
  - 187
  - 196
  has: issuer2 = recoverAddr(merkleHash, hashes[merkleHash].sig);
  says: batch revocation recovers the stored merkle signature again and compares its signer
  for:
  - notes
- id: revposter
  source: '0x2fb3c22230c39496edc13c16d09f34368346ac1d'
  file: ISmartCert.sol
  lines:
  - 170
  - 177
  has: if (!checkAccess(msg.sender, ACCESS_POSTER))
  says: revocation requires a poster, so the issuer cannot revoke a certificate alone
  for:
  - notes
- id: userright
  source: '0x2fb3c22230c39496edc13c16d09f34368346ac1d'
  file: ISmartCert.sol
  lines:
  - 72
  - 85
  has: function userRight(address userAddr, bytes1 accessRight, uint date) public
  says: userRight lets the owner set an address's access right
  for:
  - admin
  - evidence-3
- id: owner-src
  source: '0x2fb3c22230c39496edc13c16d09f34368346ac1d'
  file: ISmartCert.sol
  lines:
  - 5
  - 9
  has: address owner;
  says: owner is declared after the four mappings, so it is storage slot 4
  for:
  - admin
  - evidence-3
- id: owner
  storage: '0x2fb3c22230c39496edc13c16d09f34368346ac1d'
  slot: '0x4'
  is: '0x000000000000000000000000da7713dd63500345f7a26d44d1c378285bdd1cc1'
  says: storage slot 4 holds the owner address 0xda7713dd63500345f7a26d44d1c378285bdd1cc1
  for:
  - admin
  - evidence-3
- id: owner-code
  code: '0xda7713dd63500345f7a26d44d1c378285bdd1cc1'
  is: empty
  says: the owner account has no code at the block
  for:
  - evidence-3
- id: owner-nonce
  nonce: '0xda7713dd63500345f7a26d44d1c378285bdd1cc1'
  is: 139
  says: the owner has sent 139 transactions, so its key is live
  for:
  - evidence-3
- id: noproxy
  storage: '0x2fb3c22230c39496edc13c16d09f34368346ac1d'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the EIP-1967 implementation slot is empty, so the contract is not a proxy
  for:
  - action
  - evidence-3
  - justification
- id: noupgrade
  selector: '0x2fb3c22230c39496edc13c16d09f34368346ac1d'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - action
  - evidence-3
  - justification
- id: no1271
  bytecode: '0x2fb3c22230c39496edc13c16d09f34368346ac1d'
  has: 1626ba7e
  absent: true
  says: the code has no ERC-1271 signature check selector
  for:
  - action
- id: issuer-right
  storage: '0x2fb3c22230c39496edc13c16d09f34368346ac1d'
  slot: '0xe9cfe6afb3d7747b8749bbfa62121c216d00975827f477327df48d85bdae02eb'
  is: '0x0000000000000000000000000000000000000000000000000000000000000004'
  says: accessList[issuer] grants access right 4 (ACCESS_ISSUER)
  for:
  - evidence-3
- id: issuer-set
  storage: '0x2fb3c22230c39496edc13c16d09f34368346ac1d'
  slot: '0xe9cfe6afb3d7747b8749bbfa62121c216d00975827f477327df48d85bdae02ed'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the issuer's access entry is set (isValue true)
  for:
  - evidence-3
- id: poster-right
  storage: '0x2fb3c22230c39496edc13c16d09f34368346ac1d'
  slot: '0x16c29421e32f1f2cf47e79e56798cf3bc65d69b701992ff9f20aba13cab01f42'
  is: '0x0000000000000000000000000000000000000000000000000000000000000002'
  says: accessList[poster] grants access right 2 (ACCESS_POSTER)
  for:
  - evidence-2
- id: poster-set
  storage: '0x2fb3c22230c39496edc13c16d09f34368346ac1d'
  slot: '0x16c29421e32f1f2cf47e79e56798cf3bc65d69b701992ff9f20aba13cab01f44'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the poster's access entry is set (isValue true)
  for:
  - evidence-2
- id: certexists
  storage: '0x2fb3c22230c39496edc13c16d09f34368346ac1d'
  slot: '0x0fffd9e4c5891b0559fd6ff4a4c6770a313110e2c0f67c7171c792ee64452e69'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the certificate record exists at the block
  for:
  - evidence-2
- id: certdate
  storage: '0x2fb3c22230c39496edc13c16d09f34368346ac1d'
  slot: '0x0fffd9e4c5891b0559fd6ff4a4c6770a313110e2c0f67c7171c792ee64452e68'
  is: '0x00000000000000000000000000000000000000000000000000000000013525d2'
  says: the certificate's stored registration date is 20260306
  for:
  - evidence-2
- id: certsiglen
  storage: '0x2fb3c22230c39496edc13c16d09f34368346ac1d'
  slot: '0x0fffd9e4c5891b0559fd6ff4a4c6770a313110e2c0f67c7171c792ee64452e67'
  is: '0x0000000000000000000000000000000000000000000000000000000000000083'
  says: the stored signature is 65 bytes (length word 131)
  for:
  - evidence-2
- id: sigrecover
  call: '0x0000000000000000000000000000000000000001'
  data: '0x06b16e9875531470051154c10f1aeb156b736d2e39c14708d7e0bbaf0f1a0eed000000000000000000000000000000000000000000000000000000000000001c0c24e54b86eb775425ceed874e17075522c3513a5476f58564c8e17e90acbae677047da85b192f02d39849e34418cdafae5314c65378cb9f1eb0915a267468dc'
  is: '0x0000000000000000000000008c1ff1a04039b85da4974bc8549cc1a6a471d8b4'
  says: the stored signature recovers to 0x8c1ff1a04039b85da4974bc8549cc1a6a471d8b4
  for:
  - evidence-2
- id: verifypass
  call: '0x2fb3c22230c39496edc13c16d09f34368346ac1d'
  fn: verifyCert(bytes32,bytes32,address)(string,string)
  args:
  - '0x06b16e9875531470051154c10f1aeb156b736d2e39c14708d7e0bbaf0f1a0eed'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x8c1ff1a04039b85da4974bc8549cc1a6a471d8b4'
  from: '0xda7713dd63500345f7a26d44d1c378285bdd1cc1'
  is:
  - PASS
  - ''
  says: verifyCert returns PASS for the stored certificate and its issuer at the block
  for:
  - evidence-2
- id: verifyfail
  call: '0x2fb3c22230c39496edc13c16d09f34368346ac1d'
  fn: verifyCert(bytes32,bytes32,address)(string,string)
  args:
  - '0x06b16e9875531470051154c10f1aeb156b736d2e39c14708d7e0bbaf0f1a0eed'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000'
  from: '0xda7713dd63500345f7a26d44d1c378285bdd1cc1'
  is:
  - FAIL
  - E005
  says: verifyCert returns FAIL E005 when the recovered address does not match the named issuer
  for:
  - notes
- id: txreg
  tx: '0x8ee27ef8de693b01ac636ef80e7ec64efd5004053539d7e2f62e65487e90769f'
  to: '0x2fb3c22230c39496edc13c16d09f34368346ac1d'
  ok: true
  says: the registration transaction succeeded at block 24,596,824
  for:
  - evidence-2
- id: logreg
  logs: '0x2fb3c22230c39496edc13c16d09f34368346ac1d'
  topic: '0xc1c4ba0c997b75bb7ce6bdfc53eaec7660aba52915730266c70c827de34f9c43'
  from: 24596824
  to: 24596824
  count: 1
  has: '50415353'
  says: the contract logged one certificate registration with status PASS at block 24,596,824
  for:
  - evidence-2
- id: issuer-code
  code: '0x8c1ff1a04039b85da4974bc8549cc1a6a471d8b4'
  is: empty
  says: the issuer account has no code at the block
  for:
  - action
  - evidence-3
- id: ethbal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x2fb3c22230c39496edc13c16d09f34368346ac1d'
  is: '0'
  says: the contract holds 0 wei at the block
  for:
  - justification
- id: eip8151
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 returns nothing from ecrecover once the recovered account has real code
  for:
  - justification
  - what
- id: gascall
  bytecode: '0x2fb3c22230c39496edc13c16d09f34368346ac1d'
  has: 61646e5a03f1
  says: the precompile call is given GAS minus 25,710, not a fixed gas cap
  for:
  - notes
- id: no1271legacy
  bytecode: '0x2fb3c22230c39496edc13c16d09f34368346ac1d'
  has: 20c13b0b
  absent: true
  says: the code has no legacy ERC-1271 selector either
  for:
  - action
- id: sigdata0
  storage: '0x2fb3c22230c39496edc13c16d09f34368346ac1d'
  slot: '0x2ec5ccdab36126fd8a02ae6e81f14cac27ed1ae7b4fb26d7f003d3ef4b2145d7'
  is: '0x1c0c24e54b86eb775425ceed874e17075522c3513a5476f58564c8e17e90acba'
  says: the stored signature starts with v=28 and the r of the registration transaction
  for:
  - evidence-2
- id: sigdata1
  storage: '0x2fb3c22230c39496edc13c16d09f34368346ac1d'
  slot: '0x2ec5ccdab36126fd8a02ae6e81f14cac27ed1ae7b4fb26d7f003d3ef4b2145d8'
  is: '0xe677047da85b192f02d39849e34418cdafae5314c65378cb9f1eb0915a267468'
  says: the stored signature continues with the rest of r and s
  for:
  - evidence-2
- id: sigdata2
  storage: '0x2fb3c22230c39496edc13c16d09f34368346ac1d'
  slot: '0x2ec5ccdab36126fd8a02ae6e81f14cac27ed1ae7b4fb26d7f003d3ef4b2145d9'
  is: '0xdc00000000000000000000000000000000000000000000000000000000000000'
  says: the stored signature ends with the last byte of s
  for:
  - evidence-2
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-2fb3c222, the row's refuter
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-168, the reader who settled the row (also its author)
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  rating: MEDIUM
  note: 'kept: ISmartCert (verified source): registerCert recovers the issuer from the stored signature and requires
    it in the owner''s access list; verifyCert re-recovers the stored signature and compares it with the named issuer,
    returning E005 on failure. A certificate validly registered before its issuer''s account takes real code then
    fails verification; no ERC-1271 path, not a proxy, no upgradeTo; the owner is an EOA with nonce 139 that can
    only call userRight, and the issuer holds only ACCESS_ISSUER so revokeCert needs a poster. The contract holds
    no ETH and nothing is locked; MEDIUM PQ-15. Refuter agreed with every part. Reworded one ruled_out line to remove
    a banned word and re-checked.'
- who: "reader-168"
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Source and checks show registerCert and verifyCert both re-recover the stored issuer signature via ecrecover, the cert exists and verifies PASS, and no ERC-1271 or upgrade path exists; no duplicate."
  claims: "18b8df78ab9ec9c9ab2e704264e1306a70adea085194cfd37f5ff4e04075decd"
related: []
---

## What happens

A poster registers a certificate with an issuer's ECDSA signature; the contract stores it. Verification recovers the stored signature again and compares it with the issuer named in the call. If the issuer's account has real code then, recovery gives no address and verification returns FAIL.

## Evidence

- The [verified source](https://etherscan.io/address/0x2fb3c22230c39496edc13c16d09f34368346ac1d#code) recovers the issuer with ECDSA at registration, stores the signature, and recovers it again in verifyCert.
- A poster registered the certificate in [this transaction](https://etherscan.io/tx/0x8ee27ef8de693b01ac636ef80e7ec64efd5004053539d7e2f62e65487e90769f); the contract logged one PASS registration at that block, and the certificate is stored and verifies as PASS today.
- The [issuer](https://etherscan.io/address/0x8c1ff1a04039b85da4974bc8549cc1a6a471d8b4) has no code and holds issuer access; the [owner](https://etherscan.io/address/0xda7713dd63500345f7a26d44d1c378285bdd1cc1) can set access rights, and there is no upgrade path.

## Reviewer notes

### Mechanism

internalRegisterCert (ISmartCert.sol lines 96-124) requires the caller to have ACCESS_POSTER (99-101), recovers issuer = recoverAddr(certHash, sig) (103), requires ACCESS_ISSUER for that address (104-106), and stores hashes[certHash].sig = sig, registerDate and exists = true (118-122). recoverAddr (360-388) calls ecrecover(hash, v, r, s) (386) with no ERC-1271 or account-code check. verifyCert (263-276) and verifyCertWithID (278-298) call internalVerifyCert (236-261), which uses certHash when merkleHash is zero and merkleHash otherwise (243-251), then returns (FAIL, E005) when recoverAddr(tmpCertHash, hashes[tmpCertHash].sig) != issuer (253-256). internalRevokeCert also re-recovers hashes[merkleHash].sig and compares it with the new signature's issuer (193-196). Under EIP-8151 ecrecover returns nothing once the recovered account has real code, so a certificate registered before its issuer's account takes real code fails verification afterwards with E005. No function changes the recovery; the owner (slot 4) can only set access rights through userRight (72-85).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: Fixed gas: the only CALL in the runtime code is the ecrecover precompile call, given GAS minus 0x646e (25,710) (bytecode 61646e5a03f1); it forwards the remaining gas, so no fixed gas cap applies.
- Ruled out: ERC-1271: the code has neither 1626ba7e nor 20c13b0b, and recoverAddr only calls ecrecover (line 386).
- Ruled out: The issuer cannot revoke alone: revokeCert requires a poster (lines 170-172) and a fresh issuer signature (174-176); the issuer holds only ACCESS_ISSUER. Revocation would be recorded as E003, whereas migration makes a valid certificate read E005.
- Ruled out: Unused implementation: the address is not a proxy (EIP-1967 slot empty), a certificate is stored at the block (hashes[certHash].exists = 1, date 20260306) and verifyCert returns PASS for it.
- Ruled out: Issuer key is set: accessList[issuer] holds access right 4 (ACCESS_ISSUER) and isValue true at the block; accessList[poster] holds 2 (ACCESS_POSTER) and isValue true.
- Ruled out: Update path: no proxy, no upgradeTo selector; the owner (slot 4) is an EOA with nonce 139 and can only call userRight to set access rights, which cannot change the ecrecover check.
- Ruled out: Sender gas limits: the dossier holds no replay or failing transaction, and no sender-gas-limit row is claimed here.
- Ruled out: The stored signature is the one submitted: the hashes[certHash] data slots hold the 65-byte signature of the registration transaction, and the precompile recovers 0x8c1ff1a04039b85da4974bc8549cc1a6a471d8b4 from it.

### History

- 2026-12-19: reported by study ecrecover-caller-census.
- 2026-12-20: reviewed again and rewritten from checks that were re-run.
