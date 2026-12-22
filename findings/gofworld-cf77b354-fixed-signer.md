---
id: gofworld-cf77b354-fixed-signer
format: 2
title: Presale buyers cannot use vouchers once the signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the fixed signer's account takes real code; buyers' vouchers fail and no setter replaces
  the signer.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcf77b35497b54d89114e2d395e8fa6945e4d9f35'
  name: GOFWorld
  code: verified
  code_url: https://etherscan.io/address/0xcf77b35497b54d89114e2d395e8fa6945e4d9f35#code
  copies: 1
  upgradeable: 'no'
  admin: '0xd7eb092e721b23992185347256ca889d938096c2'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Deploy a new presale contract with a replaceable signer before the voucher signer's account takes real code.
evidence_level: source
checks:
- id: fixed
  source: '0xcf77b35497b54d89114e2d395e8fa6945e4d9f35'
  file: GOFWorld.sol
  line: 1005
  has: address private signerAddress = 0x5704AB048DaFdD4b3793BDe9F2E5ddf657588B18;
  says: the signer address is a private variable set at its declaration in the code
  for:
  - action
  - evidence-1
  - evidence-2
  - justification
  - what
- id: compare
  source: '0xcf77b35497b54d89114e2d395e8fa6945e4d9f35'
  file: GOFWorld.sol
  lines:
  - 1220
  - 1222
  has: bytes32 message = keccak256(abi.encodePacked(_word)); return (recoverSigner(message, sig) == signerAddress);
  says: the recovered signer is compared with the fixed signer address
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0xcf77b35497b54d89114e2d395e8fa6945e4d9f35'
  file: GOFWorld.sol
  line: 1217
  has: return ecrecover(message, v, r, s);
  says: the signer is recovered with ecrecover, called with all gas
  for:
  - evidence-1
  - justification
  - what
- id: caller-string
  source: '0xcf77b35497b54d89114e2d395e8fa6945e4d9f35'
  file: GOFWorld.sol
  lines:
  - 1124
  - 1135
  has: function addressToString(address _addr) internal pure returns(string memory)
  says: addressToString turns an address into its hex string
  for:
  - what
- id: msg-sender
  source: '0xcf77b35497b54d89114e2d395e8fa6945e4d9f35'
  file: GOFWorld.sol
  line: 1247
  has: require(isValidData(addressToString(msg.sender), _sig), addressToString(msg.sender));
  says: presales checks a signature over the caller's own address string
  for:
  - action
  - evidence-1
  - justification
  - what
- id: stage-guard
  source: '0xcf77b35497b54d89114e2d395e8fa6945e4d9f35'
  file: GOFWorld.sol
  lines:
  - 1245
  - 1247
  has: require(salesStage == 1 || salesStage == 2, "Presales is closed");
  says: presales runs only in sales stage 1 or 2
  for:
  - evidence-2
  - what
- id: stage2-cap
  source: '0xcf77b35497b54d89114e2d395e8fa6945e4d9f35'
  file: GOFWorld.sol
  line: 1253
  has: require(presales2Minted + _initialSupply <= presales2MaxToken, "Max Token Minted");
  says: stage 2 caps minted tokens at presales2MaxToken
  for:
  - evidence-2
- id: setter
  source: '0xcf77b35497b54d89114e2d395e8fa6945e4d9f35'
  file: GOFWorld.sol
  lines:
  - 1309
  - 1313
  has: ) public onlyOwner { salesStage = stage;
  says: setSalesStage changes salesStage and is onlyOwner
  for:
  - action
  - evidence-3
  - justification
- id: publicsales
  source: '0xcf77b35497b54d89114e2d395e8fa6945e4d9f35'
  file: GOFWorld.sol
  line: 1287
  has: require(salesStage == 3 , "Public Sales Is Closed");
  says: publicsales runs only in sales stage 3
  for:
  - notes
- id: stage
  call: '0xcf77b35497b54d89114e2d395e8fa6945e4d9f35'
  fn: salesStage()(uint16)
  is: 2
  says: salesStage is 2 at the block, so the second presale stage is open
  for:
  - evidence-2
  - what
- id: owner
  call: '0xcf77b35497b54d89114e2d395e8fa6945e4d9f35'
  fn: owner()(address)
  is: '0xd7eb092e721b23992185347256ca889d938096c2'
  says: the owner is 0xd7eb092e721b23992185347256ca889d938096c2
  for:
  - evidence-3
- id: owner-code
  code: '0xd7eb092e721b23992185347256ca889d938096c2'
  is: empty
  says: the owner account holds no code
  for:
  - evidence-3
- id: owner-nonce
  nonce: '0xd7eb092e721b23992185347256ca889d938096c2'
  is: 13
  says: the owner account has sent 13 transactions
  for:
  - evidence-3
- id: signer-slot
  storage: '0xcf77b35497b54d89114e2d395e8fa6945e4d9f35'
  slot: '0x10'
  is: '0x0000000000000000000000025704ab048dafdd4b3793bde9f2e5ddf657588b18'
  says: slot 16 holds the signer address and stage 2
  for:
  - evidence-2
  - what
- id: signer-code
  code: '0x5704ab048dafdd4b3793bde9f2e5ddf657588b18'
  is: empty
  says: the signer account holds no code at the block
  for:
  - action
  - justification
  - what
- id: sold
  storage: '0xcf77b35497b54d89114e2d395e8fa6945e4d9f35'
  slot: '0x9'
  is: 26
  says: 26 tokens are sold at the block
  for:
  - notes
- id: assets
  storage: '0xcf77b35497b54d89114e2d395e8fa6945e4d9f35'
  slot: '0x5'
  is: 6888
  says: the sale cap totalTokenAssets is 6,888
  for:
  - notes
- id: presales2-minted
  storage: '0xcf77b35497b54d89114e2d395e8fa6945e4d9f35'
  slot: '0xc'
  is: 22
  says: 22 tokens were minted in presale stage 2
  for:
  - evidence-2
- id: presales2-max
  storage: '0xcf77b35497b54d89114e2d395e8fa6945e4d9f35'
  slot: '0x8'
  is: 2888
  says: the stage 2 cap presales2MaxToken is 2,888
  for:
  - notes
- id: no-1271
  bytecode: '0xcf77b35497b54d89114e2d395e8fa6945e4d9f35'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 selector is absent from the runtime code
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-cf77b354, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-200, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: GOFWorld 0xcf77b354: presale mints check an ECDSA signature over the caller''s address against signerAddress
    fixed at its declaration (slot 16, no setter, no upgrade). The signed path is live at the block (salesStage
    2, sold 26 of 6,888); the live owner can change the stage with onlyOwner setSalesStage. Migration notice (PQ-17,
    INFORMATIONAL, impact liveness, unfixed third-party): if the signer account takes real code, buyers who submit
    its vouchers lose the mint while the signer loses nothing; the digest binds msg.sender so the signer cannot
    send the call and vouch for it. Fix: deploy a new contract with a replaceable signer, or keep the signer account
    free of real code, before it takes real code. Author and refuter agree; no correction.'
- who: "reader-200"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: checks pass: presales compares ecrecover over the caller's address to the fixed signerAddress, stage 2 live, no setter; buyers lose, third-party"
  claims: "fa2cfc3c996ac540851b471a253d03f1bfb49ea9effa034acbf17e5f4abd03b3"
related: []
---

## What happens

Presale mints need a signature over the caller's address, checked against a fixed signer; stage 2 is open. If that signer takes real code, recovery returns nothing and buyers' vouchers fail (an EIP-7702 delegation still works). Buyers cannot make the signer vouch; the signature binds the caller.

## Evidence

- [code](https://etherscan.io/address/0xcf77b35497b54d89114e2d395e8fa6945e4d9f35#code): presales checks a signature over the caller's address with ecrecover against the fixed signer.
- [code](https://etherscan.io/address/0xcf77b35497b54d89114e2d395e8fa6945e4d9f35#code): the signer address is set at its declaration; stage 2 is open, with 22 second-stage tokens minted.
- [code](https://etherscan.io/address/0xcf77b35497b54d89114e2d395e8fa6945e4d9f35#code): the owner can change the sales stage with setSalesStage (onlyOwner); the owner is an EOA that has sent 13 transactions.

## Reviewer notes

### Mechanism

presales (GOFWorld.sol lines 1239-1278) requires salesStage 1 or 2 (line 1245), sold + _initialSupply <= totalTokenAssets (line 1246) and isValidData(addressToString(msg.sender), _sig) (line 1247), then takes payment and mints. isValidData (lines 1220-1223) hashes the caller's address string and compares recoverSigner(message, sig) with signerAddress; recoverSigner calls ecrecover with all gas (line 1217). signerAddress is a private state variable initialised to 0x5704ab048dafdd4b3793bde9f2e5ddf657588b18 at its declaration (line 1005) and stored in slot 16; the verified source mentions it nowhere else and no function assigns it. setSalesStage (lines 1309-1313, onlyOwner) writes salesStage; the owner is 0xd7eb092e721b23992185347256ca889d938096c2, an EOA with nonce 13. At the block salesStage is 2, sold is 26 of 6,888 and presales2Minted is 22 of 2,888, so the signed path is live and has been used. If the signer's account takes real code, ecrecover returns nothing, isValidData is false and presales reverts for buyers; gas is not the limit, since all gas is forwarded. The signature covers addressToString(msg.sender), so the signer cannot submit it for a buyer, and the buyer's call never runs the signer's code, so the signer cannot vouch.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: the runtime code holds neither form of the ERC-1271 selector and the source has no isValidSignature, code-size test or call to the signer; isValidData only compares the ecrecover result (lines 1220-1223).
- Ruled out: Key state: slot 16 holds 0x5704ab048dafdd4b3793bde9f2e5ddf657588b18, the value declared at line 1005, not zero; the signer account has no code at the block, so recovery returns it today.
- Ruled out: Path state: salesStage is 2, sold 26 of 6,888, presales2Minted 22 of 2,888; setSalesStage (onlyOwner) can change the stage, and the owner 0xd7eb092e721b23992185347256ca889d938096c2 is an EOA with nonce 13, so the signed path is live.
- Ruled out: Fixed gas: ecrecover is called with all gas (line 1217); no gas amount is fixed in the code.
- Ruled out: PQ-15: the signature is checked in the same call that mints; no earlier on-chain step relies on it.
- Ruled out: Direct path: publicsales (lines 1281-1307) needs salesStage 3; the stage is 2 at the block, so it is not open; the owner can set the stage later.
- Ruled out: One address in use: not a proxy (no DELEGATECALL in the runtime code, upgradeable no), and 22 second-stage presale tokens were minted through the signed path.
- Ruled out: Amended text: buyers submit the vouchers and cannot make the signer's account vouch; the signer cannot send the transaction for a buyer because the digest binds addressToString(msg.sender), so unfixed: third-party.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
