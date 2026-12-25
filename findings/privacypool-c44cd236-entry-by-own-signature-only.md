---
id: privacypool-c44cd236-entry-by-own-signature-only
format: 2
title: Employers whose accounts take real code cannot disburse through the pool
status: confirmed
severity: INFORMATIONAL
justification: 'Only the relayer sends disburse and it earns nothing, so an employer with real code cannot vouch in it.'
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc44cd23614701522d1555ba465ff7d7acf3f72ca'
  name: PrivacyPool
  code: verified
  code_url: https://etherscan.io/address/0xc44cd23614701522d1555ba465ff7d7acf3f72ca#code
  copies: 1
  upgradeable: 'no'
  admin: '0x53127719c4a3e24aeaa751a6e76055140db80593'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: no-vouch
action: Tell employers to finish disbursing through the pool before moving their accounts to real code; an EIP-7702
  delegation keeps working.
evidence_level: source
checks:
- id: relayer-gate
  source: '0xc44cd23614701522d1555ba465ff7d7acf3f72ca'
  file: contracts/PrivacyPoolClear.sol
  lines:
  - 231
  - 234
  has: require(msg.sender == RELAYER_ADDRESS, "Caller is not the relayer");
  says: onlyRelayer admits only the relayer address
  for:
  - evidence-2
  - justification
  - what
- id: relayer-addr
  call: '0xc44cd23614701522d1555ba465ff7d7acf3f72ca'
  fn: getRELAYER_ADDRESS()(address)
  is: '0x2a385426fb84b1948dbd9e3fafcb28fe23c9b8ee'
  says: the relayer address at the block is 0x2A385426FB84b1948Dbd9E3FAFcb28Fe23c9B8eE
  for:
  - what
- id: verify-hash
  source: '0xc44cd23614701522d1555ba465ff7d7acf3f72ca'
  file: contracts/PrivacyPoolClear.sol
  lines:
  - 245
  - 255
  has: return ecrecover(messageDigest, v, r, s);
  says: verifyHash recovers with ecrecover over the eth-signed hash
  for:
  - action
  - evidence-1
  - what
- id: disburse
  source: '0xc44cd23614701522d1555ba465ff7d7acf3f72ca'
  file: contracts/PrivacyPoolClear.sol
  line: 303
  has: function disburse(
  says: disburse is onlyRelayer and takes the relayer and employer signatures
  for:
  - evidence-2
  - justification
  - what
- id: disburse-relayer
  source: '0xc44cd23614701522d1555ba465ff7d7acf3f72ca'
  file: contracts/PrivacyPoolClear.sol
  lines:
  - 315
  - 318
  has: bool verified = verifyHash(_hashRelayer, _v[0], _r[0], _s[0]) == signer1;
  says: disburse checks the relayer signature against signer1
  for:
  - evidence-2
- id: disburse-employer
  source: '0xc44cd23614701522d1555ba465ff7d7acf3f72ca'
  file: contracts/PrivacyPoolClear.sol
  lines:
  - 321
  - 324
  has: require(employerAddress == _senderAddress, "Employer signature verification failed");
  says: disburse requires the employer's signature to recover _senderAddress
  for:
  - action
  - evidence-1
  - justification
  - what
- id: disburse-pull
  source: '0xc44cd23614701522d1555ba465ff7d7acf3f72ca'
  file: contracts/PrivacyPoolClear.sol
  line: 328
  has: token.safeTransferFrom(_senderAddress, address(this), _value);
  says: disburse pulls the employer's tokens into the pool
  for:
  - evidence-3
  - what
- id: signer1
  source: '0xc44cd23614701522d1555ba465ff7d7acf3f72ca'
  file: contracts/PrivacyPoolClear.sol
  lines:
  - 240
  - 242
  has: function setSigner1(address _signer) public onlyOwner {
  says: the owner can replace signer1
  for:
  - notes
- id: no-1271
  selector: '0xc44cd23614701522d1555ba465ff7d7acf3f72ca'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the runtime code has no ERC-1271 isValidSignature selector
  for:
  - action
  - evidence-1
- id: no-1271-legacy
  selector: '0xc44cd23614701522d1555ba465ff7d7acf3f72ca'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the runtime code has no legacy isValidSignature selector
  for:
  - action
  - evidence-1
- id: code
  code: '0xc44cd23614701522d1555ba465ff7d7acf3f72ca'
  is: contract
  bytes: 13105
  says: the address runs its verified code directly, with no proxy
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xc44cd23614701522d1555ba465ff7d7acf3f72ca'
  is: 0
  says: the contract holds no ETH at the block
  for:
  - notes
- id: census
  ref: https://github.com/ethereum/pq-chain-analysis/blob/8da0773310db79551c2bd403a39951dbd2ebf3bb/studies/ecrecover-caller-census/results/tail.csv
  says: the census records 16 recoveries on this code, the last at block 24,599,940
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c44cd236, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-186, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: PrivacyPool 0xc44cd236: disburse (PrivacyPoolClear.sol 303-333) is public onlyRelayer (311; 231-234
    requires msg.sender == RELAYER_ADDRESS, 0x2A385426FB84b1948Dbd9E3FAFcb28Fe23c9B8eE at the block). It checks
    the relayer signature against signer1 (315-318) and the employer signature with verifyHash == _senderAddress
    (321-324); verifyHash (245-255) calls ecrecover (254). Passing pulls the employer''s tokens into the pool (328)
    and inserts the leaves (329-332). PQ-21 entry-by-own-signature-only, migration notice, INFORMATIONAL, liveness:
    an employer whose account takes real code cannot disburse; the relayer sends and the employer''s account is
    never called before the check, so the employer cannot vouch; unfixed: no-vouch (lead ruling #4197). signer1
    and RELAYER_ADDRESS are onlyOwner (owner 0x53127719c4A3E24AeaA751A6e76055140db80593). No ERC-1271 path; contract
    holds 0 ETH. Refuter r-c44cd236 agreed; draft and refute written in the reader session (subagent quota unavailable).'
- who: "reader-186"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by source and call checks at the block: disburse is onlyRelayer with the relayer address read, verifyHash recovers with ecrecover against _senderAddress and signer1, the tokens are pulled by transferFrom, there is no ERC-1271 path, and 0 ETH is held."
  claims: "9caa071f8379c941f92f93cf3b8787c24894036b80653392905070443d94dde8"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass. The relayer sends the call and earns nothing, so the signer's wallet has no turn to vouch: no-vouch stays."
  claims: "517e62e1e4e7361e95614ef9a6f208fd9928d2f250cd0fd56bc306ad69320ca6"
- who: "skylenet:T-01a2ad45-a70a-7664-bae8-1419c94e2142, GLM"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: relayer-gate and relayer-addr show only the relayer sends disburse and it is paid nothing, so the employer cannot vouch: no-vouch holds"
  claims: "517e62e1e4e7361e95614ef9a6f208fd9928d2f250cd0fd56bc306ad69320ca6"
related: []
---

## What happens

disburse pulls an employer's tokens into the pool when the relayer sends it and the employer's ECDSA signature verifies. Only the relayer address sends it, and it is paid nothing, so an employer whose account takes real code cannot vouch. An EIP-7702 delegation works.

## Evidence

- [PrivacyPoolClear.sol](https://etherscan.io/address/0xc44cd23614701522d1555ba465ff7d7acf3f72ca#code) recovers the employer with ecrecover in verifyHash and requires it to equal _senderAddress; no ERC-1271 path.
- [disburse](https://etherscan.io/address/0xc44cd23614701522d1555ba465ff7d7acf3f72ca#code) is onlyRelayer and also requires a relayer signature from signer1.
- [disburse](https://etherscan.io/address/0xc44cd23614701522d1555ba465ff7d7acf3f72ca#code) then pulls the employer's tokens into the pool and inserts the leaves.

## Reviewer notes

### Mechanism

PrivacyPoolClear.sol: disburse (303-333) is public onlyRelayer (311); onlyRelayer (231-234) requires msg.sender == RELAYER_ADDRESS (at the block 0x2A385426FB84b1948Dbd9E3FAFcb28Fe23c9B8eE). It checks the relayer signature with verifyHash(_hashRelayer, _v[0], _r[0], _s[0]) == signer1 (315-318) and the employer signature with verifyHash(_hash1, _v[1], _r[1], _s[1]) == _senderAddress (321-324). verifyHash (245-255) calls ecrecover over the eth-signed hash (254). Neither ERC-1271 selector is in the runtime code, so an empty recovery does not equal a nonzero employer and the require reverts. Passing pulls the employer's tokens into the pool with safeTransferFrom(_senderAddress, address(this), _value) (328) and inserts the leaves (329-332). Only the relayer can send disburse, and the employer's tokens go to the pool, so the signer's wallet has no turn to vouch: `unfixed: no-vouch`. The contract holds 0 ETH at the block. The census records 16 recoveries on this code, the last at block 24,599,940.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for employers with real code: the runtime code has neither isValidSignature selector and verifyHash recovers with ecrecover only.
- Ruled out: a direct call for the employer: disburse is the only function that takes the employer's signature and it is onlyRelayer (311).
- Ruled out: the employer is the caller: onlyRelayer requires msg.sender == RELAYER_ADDRESS (231-234), so the relayer sends and the employer is not the caller.
- Ruled out: the employer is called first: disburse checks both signatures (315-324) before the transferFrom (328) and never calls the employer's account.
- Ruled out: a fixed or tight gas amount: ecrecover is called with all remaining gas (254).
- Ruled out: a closed path: the contract is not a proxy and the census records 16 recoveries, the last at block 24,599,940.
- Ruled out: another copy of the code: the dossier lists no copies and no dependents.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #5008: re-judged by the owner's sender ruling of 2026-12-23: the relayer sends the call and earns nothing, so it stays no-vouch.
