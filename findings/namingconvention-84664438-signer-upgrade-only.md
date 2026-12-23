---
id: namingconvention-84664438-signer-upgrade-only
format: 2
title: Creepz renaming stops if its signer key's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Users submit the signer's approvals and cannot make it vouch; replacing the key takes a proxy upgrade.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x84664438ee9ac81d505ac854e1912e9b6e059b9a'
  name: NamingConvention
  code: verified
  code_url: https://etherscan.io/address/0xa8184b4bfb97f6cc4868e13a9bdba92c4931b927#code
  proxy_of: '0xa8184b4bfb97f6cc4868e13a9bdba92c4931b927'
  copies: 1
  upgradeable: 'yes'
  admin: '0x5678de8fbf89ae22aebd2217d3d15fee468f4aac'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Upgrade the proxy to code with a signer setter, and replace the signer key before its account takes real
  code.
evidence_level: source
checks:
- id: recover
  source: '0xa8184b4bfb97f6cc4868e13a9bdba92c4931b927'
  file: contracts/name-change/NamingConvention.sol
  line: 137
  has: address receivedAddress = ECDSA.recover(message, signature);
  says: the name approval is recovered with ECDSA
  for:
  - evidence-1
  - what
- id: compare
  source: '0xa8184b4bfb97f6cc4868e13a9bdba92c4931b927'
  file: contracts/name-change/NamingConvention.sol
  line: 138
  has: return (receivedAddress != address(0) && receivedAddress == signer);
  says: the recovered address must equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: gate
  source: '0xa8184b4bfb97f6cc4868e13a9bdba92c4931b927'
  file: contracts/name-change/NamingConvention.sol
  line: 78
  has: require(_validateData(_title, _firstName, _secondName, signature), "Invalid Data Provided");
  says: renameCreepz reverts unless the signer's approval checks out
  for:
  - evidence-2
  - justification
  - what
- id: owner
  source: '0xa8184b4bfb97f6cc4868e13a9bdba92c4931b927'
  file: contracts/name-change/NamingConvention.sol
  line: 79
  has: require(_validateCreepzOwner(_creepzId, _msgSender()), "!Creepz owner");
  says: the caller must own the Creepz it renames
  for:
  - what
- id: initonce
  source: '0xa8184b4bfb97f6cc4868e13a9bdba92c4931b927'
  file: contracts/name-change/NamingConvention.sol
  lines:
  - 44
  - 52
  has: signer = _signer;
  says: the signer is written in initialize, which carries the initializer modifier
  for:
  - action
  - justification
  - what
- id: reinit
  call: '0x84664438ee9ac81d505ac854e1912e9b6e059b9a'
  fn: initialize(address,address,address,address)()
  args:
  - '0x0000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000001'
  reverts_with: 'Initializable: contract is already initialized'
  says: initialize cannot run again on the proxy
  for:
  - action
  - justification
  - what
- id: signer
  call: '0x84664438ee9ac81d505ac854e1912e9b6e059b9a'
  fn: signer()(address)
  is: '0x3f2c152b91d1ca6ab86a94f113e778aa2ee8dffc'
  says: the stored signer is 0x3f2c…dffc
  for:
  - what
- id: signercode
  code: '0x3f2c152b91d1ca6ab86a94f113e778aa2ee8dffc'
  is: empty
  says: the signer's account has no code at the block
  for:
  - what
- id: paused
  call: '0x84664438ee9ac81d505ac854e1912e9b6e059b9a'
  fn: isPaused()(bool)
  is: false
  says: renaming is not paused
  for:
  - evidence-2
- id: auth
  call: '0xeb57bf569ad976974c1f861a5923a59f40222451'
  data: '0xbfd77e2b0000000000000000000000008e18d7f89cb8b5c8a8e4bc5daee915b61ba76ff80000000000000000000000000000000000000000000000000000000000000000'
  from: '0x84664438ee9ac81d505ac854e1912e9b6e059b9a'
  is: 0x
  says: LOOMI's spendLoomi accepts a call from this proxy (its caller is authorised)
  for:
  - what
- id: padmin
  call: '0x5678de8fbf89ae22aebd2217d3d15fee468f4aac'
  fn: getProxyImplementation(address)(address)
  args:
  - '0x84664438ee9ac81d505ac854e1912e9b6e059b9a'
  is: '0xa8184b4bfb97f6cc4868e13a9bdba92c4931b927'
  says: the proxy's admin contract manages this proxy and reports the NamingConvention implementation
  for:
  - action
  - justification
  - what
- id: pupgrade
  selector: '0x5678de8fbf89ae22aebd2217d3d15fee468f4aac'
  fn: upgrade(address,address)
  says: the admin contract's code has the selector of upgrade(address,address)
  for:
  - action
  - justification
  - what
- id: powner
  call: '0x5678de8fbf89ae22aebd2217d3d15fee468f4aac'
  fn: owner()(address)
  is: '0x8e18d7f89cb8b5c8a8e4bc5daee915b61ba76ff8'
  says: the admin contract's owner is 0x8e18…6ff8
  for:
  - action
- id: pownernonce
  nonce: '0x8e18d7f89cb8b5c8a8e4bc5daee915b61ba76ff8'
  is: 7
  says: the admin owner has sent 7 transactions
  for:
  - action
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-84664438, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-206, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Creepz naming proxy; PQ-17, INFORMATIONAL, unfixed: third-party. Users send renames approved
    by one key they cannot make vouch, and only a proxy upgrade replaces it. The refuter agreed; no correction.'
- who: "reader-206"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: renameCreepz compares ECDSA with the stored signer, written only by the locked initializer; the ProxyAdmin's owner can upgrade; the path is live."
  claims: "6054dbb1b87b8352de93a874b86d846461cb72f2d1b5572c48d0acada0ddb8a5"
related: []
---

## What happens

Creepz owners rename their NFT here by spending LOOMI, with a name that a stored signer key approved by an ECDSA signature. If that key's account takes real code, every rename fails; an EIP-7702 delegation keeps working. The key is set once at initialisation, so replacing it takes a proxy upgrade.

## Evidence

- [_validateData](https://etherscan.io/address/0xa8184b4bfb97f6cc4868e13a9bdba92c4931b927#code) recovers the signature with ECDSA and accepts it only when it equals the stored signer.
- [renameCreepz](https://etherscan.io/address/0xa8184b4bfb97f6cc4868e13a9bdba92c4931b927#code) requires that check, and renaming is not paused.

## Reviewer notes

### Mechanism

The proxy runs NamingConvention. renameCreepz (line 71) is nonReentrant and whenNotPaused; isPaused is false at the block. It requires _validateData (line 78), which hashes (title, first name, second name), applies the eth-signed-message prefix, recovers with OpenZeppelin ECDSA.recover (line 137) and compares with the stored signer (line 138), then requires the caller to own the Creepz directly or through staking (line 79, creepzRestriction true), and calls loomi.spendLoomi for the price; LOOMI authorises this proxy (a spendLoomi call from it returns without revert). The signer, an account with no code and nonce 0 at the block, is written only in initialize (line 52), which is behind initializer and reverts as already initialized. The proxy's EIP-1967 admin is an OpenZeppelin ProxyAdmin whose owner, an account with nonce 7, can call upgrade. Users submit the signer's signature in their own transaction; they cannot make the signer's account vouch, so the amended text does not cover them.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: _validateData uses only ECDSA.recover (lines 134-139), and the ECDSA library has no isValidSignature.
- Ruled out: a direct path without the signature: the only other function that writes a name, retractName (line 174), is onlyOwner and sets the default name 'Creepz #id', not a user's choice.
- Ruled out: a closed path: renaming is unpaused, the signer is set, and LOOMI accepts spendLoomi from this proxy at the block.
- Ruled out: a setter for the signer: no function other than initialize assigns signer (lines 21-234), and initialize reverts as already initialized.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
