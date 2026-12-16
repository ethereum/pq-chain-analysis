---
id: portcontract-c3afaccd-rotate-signer-before-migrating
format: 2
title: Signer accounts must be replaced before they take real code
status: confirmed
severity: INFORMATIONAL
justification: Signatures count from stored signer accounts; the owner can add new ones.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc3afaccd86b581a237a5a3aaabb8d173ac852aee'
  name: PortContract
  code: verified
  code_url: https://etherscan.io/address/0xf95e5cdc64314f41bf59aebc6b427557b523b90f#code
  proxy_of: '0xf95e5cdc64314f41bf59aebc6b427557b523b90f'
  copies: 2
  family: f1ab3f79d2be4efceb784add4e64c391
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Add replacement signers with addSigner before a signer account moves to real code.
evidence_level: source
checks:
- id: name
  source: '0xf95e5cdc64314f41bf59aebc6b427557b523b90f'
  file: portContract.sol
  lines:
  - 426
  - 426
  has: contract PortContract is Ownable, Proxiable, DataLayout {
  says: the contract is named PortContract
  for:
  - name
- id: exec
  source: '0xf95e5cdc64314f41bf59aebc6b427557b523b90f'
  file: portContract.sol
  lines:
  - 574
  - 596
  has: function execute(
  says: the whole execute function
  for:
  - what
- id: recover
  source: '0xf95e5cdc64314f41bf59aebc6b427557b523b90f'
  file: portContract.sol
  lines:
  - 588
  - 588
  has: address recovered = ecrecover(hashes[0], sigV[i], sigR[i], sigS[i]);
  says: each signature is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: stored
  source: '0xf95e5cdc64314f41bf59aebc6b427557b523b90f'
  file: portContract.sol
  lines:
  - 589
  - 589
  has: isValidSigner[recovered]
  says: the recovered address must be a stored valid signer
  for:
  - evidence-1
  - justification
  - what
- id: addfn
  source: '0xf95e5cdc64314f41bf59aebc6b427557b523b90f'
  file: portContract.sol
  lines:
  - 506
  - 506
  has: function addSigner(address[] memory _signers) public onlyOwner {
  says: addSigner adds signers and is guarded by onlyOwner
  for:
  - action
- id: add
  source: '0xf95e5cdc64314f41bf59aebc6b427557b523b90f'
  file: portContract.sol
  lines:
  - 510
  - 510
  has: isValidSigner[_signers[i]] = true;
  says: addSigner marks each new account a valid signer
  for:
  - action
  - justification
- id: owner
  call: '0xc3afaccd86b581a237a5a3aaabb8d173ac852aee'
  fn: owner()(address)
  is: '0x7474fcc783c49f3694a973559100c8753f1bf3a8'
  says: the proxy reads this owner
  for:
  - action
  - justification
- id: ownercode
  code: '0x7474fcc783c49f3694a973559100c8753f1bf3a8'
  is: empty
  says: the owner account reads empty code
  for:
  - action
- id: thr
  call: '0xc3afaccd86b581a237a5a3aaabb8d173ac852aee'
  fn: threshold()(uint256)
  is: '2'
  says: threshold reads 2
  for:
  - what
- id: nonce148
  call: '0xc3afaccd86b581a237a5a3aaabb8d173ac852aee'
  fn: nonce()(uint256)
  is: '148'
  says: nonce reads 148
  for:
  - what
- id: guard
  call: '0xc3afaccd86b581a237a5a3aaabb8d173ac852aee'
  data: '0x3d99bcea00000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000001c000000000000000000000000000000000000000000000000000000000000002200000000000000000000000000000000000000000000000000000000000000280000000000000000000000000000000000000000000000000000000000000000345544800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000001b000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000011111111111111111111111111111111111111111111111111111111111111111'
  from: '0x905cda1249e1f5339290f1bf937a3fd297fc4d67'
  reverts_with: Invalid signer
  says: a call from a listed signer with a bad signature reaches the recovery check and reverts Invalid signer
  for:
  - what
- id: guard2
  call: '0xc3afaccd86b581a237a5a3aaabb8d173ac852aee'
  data: '0x3d99bcea00000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000001c000000000000000000000000000000000000000000000000000000000000002200000000000000000000000000000000000000000000000000000000000000280000000000000000000000000000000000000000000000000000000000000000345544800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000001b000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000011111111111111111111111111111111111111111111111111111111111111111'
  from: '0x0000000000000000000000000000000000000002'
  reverts_with: Caller must be a valid signer
  says: the same call from another account reverts Caller must be a valid signer
  for:
  - what
- id: s1-code
  code: '0x905cda1249e1f5339290f1bf937a3fd297fc4d67'
  is: empty
  says: the account reads empty code
  for:
  - what
- id: s1-valid
  call: '0xc3afaccd86b581a237a5a3aaabb8d173ac852aee'
  fn: isValidSigner(address)(bool)
  args:
  - '0x905cda1249e1f5339290f1bf937a3fd297fc4d67'
  is: 'true'
  says: the proxy lists this account as a valid signer
  for:
  - what
- id: s2-code
  code: '0x176027790503d06767f4ecfcdb9b1da78d0125c4'
  is: empty
  says: the account reads empty code
  for:
  - what
- id: s2-valid
  call: '0xc3afaccd86b581a237a5a3aaabb8d173ac852aee'
  fn: isValidSigner(address)(bool)
  args:
  - '0x176027790503d06767f4ecfcdb9b1da78d0125c4'
  is: 'true'
  says: the proxy lists this account as a valid signer
  for:
  - what
- id: s3-code
  code: '0xbd7d46ac79b2da67c79a966d35f8372e1496a312'
  is: empty
  says: the account reads empty code
  for:
  - what
- id: s3-valid
  call: '0xc3afaccd86b581a237a5a3aaabb8d173ac852aee'
  fn: isValidSigner(address)(bool)
  args:
  - '0xbd7d46ac79b2da67c79a966d35f8372e1496a312'
  is: 'true'
  says: the proxy lists this account as a valid signer
  for:
  - what
- id: s4-code
  code: '0x15cf3a2afd0e58b774427b28f39d3002cd085944'
  is: empty
  says: the account reads empty code
  for:
  - what
- id: s4-valid
  call: '0xc3afaccd86b581a237a5a3aaabb8d173ac852aee'
  fn: isValidSigner(address)(bool)
  args:
  - '0x15cf3a2afd0e58b774427b28f39d3002cd085944'
  is: 'true'
  says: the proxy lists this account as a valid signer
  for:
  - what
- id: arr0
  call: '0xc3afaccd86b581a237a5a3aaabb8d173ac852aee'
  fn: signersArr(uint256)(address)
  args:
  - '0'
  is: '0x905cda1249e1f5339290f1bf937a3fd297fc4d67'
  says: signersArr index 0 reads this address
  for:
  - what
- id: arr1
  call: '0xc3afaccd86b581a237a5a3aaabb8d173ac852aee'
  fn: signersArr(uint256)(address)
  args:
  - '1'
  is: '0x176027790503d06767f4ecfcdb9b1da78d0125c4'
  says: signersArr index 1 reads this address
  for:
  - what
- id: arr2
  call: '0xc3afaccd86b581a237a5a3aaabb8d173ac852aee'
  fn: signersArr(uint256)(address)
  args:
  - '2'
  is: '0xbd7d46ac79b2da67c79a966d35f8372e1496a312'
  says: signersArr index 2 reads this address
  for:
  - what
- id: arr3
  call: '0xc3afaccd86b581a237a5a3aaabb8d173ac852aee'
  fn: signersArr(uint256)(address)
  args:
  - '3'
  is: '0x15cf3a2afd0e58b774427b28f39d3002cd085944'
  says: signersArr index 3 reads this address
  for:
  - what
- id: arr4
  call: '0xc3afaccd86b581a237a5a3aaabb8d173ac852aee'
  fn: signersArr(uint256)(address)
  args:
  - '4'
  reverts: true
  says: signersArr index 4 reverts
  for:
  - what
- id: g-thr
  source: '0xf95e5cdc64314f41bf59aebc6b427557b523b90f'
  file: portContract.sol
  lines:
  - 581
  - 584
  has: require(sigR.length >= threshold
  says: execute requires the signature count to reach threshold, a valid signer as caller and an unused hash
  for:
  - what
- id: g-loop
  source: '0xf95e5cdc64314f41bf59aebc6b427557b523b90f'
  file: portContract.sol
  lines:
  - 587
  - 591
  has: signHistory[nonce][recovered]
  says: each recovered address must not have signed at this nonce and must be a valid signer
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-0xc3afaccd, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-131, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: Signatures count from stored signer accounts; the owner can add new ones.;
    the refuter was agree, with no objections.'
- who: "reader-131"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: execute (portContract.sol:588-589) recovers with ecrecover and requires isValidSigner; guard reads show the path runs (nonce 148, threshold 2) and addSigner is onlyOwner."
  claims: "b802634d9f142e9f9c45e644ad33076ed9bc88b16ffdfcfc47c5fda827d8000b"
related: []
---

## What happens

execute recovers each signature with ecrecover and requires a stored signer. signersArr indexes 0 to 3 read four addresses with no code; index 4 reverts. A signer that takes real code stops counting. threshold reads 2 and nonce reads 148; a bad signature from a listed signer reverts Invalid signer.

## Evidence

- [execute](https://etherscan.io/address/0xf95e5cdc64314f41bf59aebc6b427557b523b90f#code) recovers with ecrecover and requires isValidSigner for the result.

## Reviewer notes

### Mechanism

recover and stored show the signature check; guard shows a bad signature reaches it from a listed signer; add and addfn show the setter guarded by onlyOwner; owner and ownercode show who the owner reads as.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: execute cited whole (exec): its signature check is the ecrecover line cited by recover.
- Ruled out: threshold and nonce are read values (thr, nonce148); nothing else is claimed about the path.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
