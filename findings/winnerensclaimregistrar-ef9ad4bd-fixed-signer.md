---
id: winnerensclaimregistrar-ef9ad4bd-fixed-signer
format: 2
title: Winners' name claims stop if the claim signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: If the signer takes real code, claims stop, and the winners who submit its vouchers cannot prevent
  it.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xef9ad4bd204eace9d2b2a0f53326c7e83e8c49f9'
  name: WinnerEnsClaimRegistrar
  code: verified
  code_url: https://etherscan.io/address/0xef9ad4bd204eace9d2b2a0f53326c7e83e8c49f9#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Keep the claim signer's account free of real code; this registrar cannot take another signer.
evidence_level: source
checks:
- id: signer-decl
  source: '0xef9ad4bd204eace9d2b2a0f53326c7e83e8c49f9'
  file: contracts/WinnerEnsClaimRegistrar.sol
  line: 27
  has: address public immutable claimSigner;
  says: the claim signer is an immutable address
  for:
  - action
  - evidence-1
  - what
- id: signer-set
  source: '0xef9ad4bd204eace9d2b2a0f53326c7e83e8c49f9'
  file: contracts/WinnerEnsClaimRegistrar.sol
  line: 46
  has: claimSigner = claimSigner_;
  says: the constructor is where the claim signer is set
  for:
  - evidence-1
  - what
- id: signer-compare
  source: '0xef9ad4bd204eace9d2b2a0f53326c7e83e8c49f9'
  file: contracts/WinnerEnsClaimRegistrar.sol
  line: 72
  has: if (recovered != claimSigner) revert InvalidSignature();
  says: a voucher is accepted only when it recovers to the claim signer
  for:
  - evidence-1
  - justification
  - what
- id: recover-call
  source: '0xef9ad4bd204eace9d2b2a0f53326c7e83e8c49f9'
  file: contracts/WinnerEnsClaimRegistrar.sol
  line: 71
  has: address recovered = ECDSA.recover(_hashTypedDataV4(structHash), signature);
  says: the voucher is recovered with ECDSA, with no contract-signature branch
  for:
  - what
- id: ens-call
  source: '0xef9ad4bd204eace9d2b2a0f53326c7e83e8c49f9'
  file: contracts/WinnerEnsClaimRegistrar.sol
  line: 76
  has: ens.setSubnodeRecord(
  says: the claim writes the name through the name registry and calls the signer nowhere
  for:
  - what
- id: raffle-text
  source: '0xef9ad4bd204eace9d2b2a0f53326c7e83e8c49f9'
  file: contracts/WinnerEnsClaimRegistrar.sol
  line: 18
  has: Lets verified raffle winners claim
  says: the contract lets raffle winners claim names
  for:
  - what
- id: zero-check
  source: '0xef9ad4bd204eace9d2b2a0f53326c7e83e8c49f9'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 190
  - 192
  has: address signer = ecrecover(hash, v, r, s); if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature,
    bytes32(0));
  says: a recovery that returns no address is reported as an invalid signature
  for:
  - what
- id: recover-throw
  source: '0xef9ad4bd204eace9d2b2a0f53326c7e83e8c49f9'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 124
  - 126
  has: function recover(bytes32 hash, bytes memory signature) internal pure returns (address) { (address recovered,
    RecoverError error, bytes32 errorArg) = tryRecover(hash, signature); _throwError(error, errorArg);
  says: ECDSA.recover passes an invalid signature to _throwError
  for:
  - justification
  - what
- id: throw-revert
  source: '0xef9ad4bd204eace9d2b2a0f53326c7e83e8c49f9'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 276
  - 277
  has: '} else if (error == RecoverError.InvalidSignature) { revert ECDSAInvalidSignature();'
  says: an invalid signature reverts
  for:
  - what
- id: signer-code
  code: '0x655f553ff96791c225c97a07691c1cc198a223c4'
  is: empty
  says: the claim signer's account has no code at the block, so its vouchers recover today
  for:
  - action
  - evidence-2
- id: signer-nonce
  nonce: '0x655f553ff96791c225c97a07691c1cc198a223c4'
  is: 14
  says: the claim signer's account has sent 14 transactions at the block
  for:
  - evidence-2
- id: signer-call
  call: '0xef9ad4bd204eace9d2b2a0f53326c7e83e8c49f9'
  fn: claimSigner()(address)
  is: '0x655f553ff96791c225c97a07691c1cc198a223c4'
  says: the registrar's claim signer is 0x655f
  for:
  - evidence-2
- id: tx-13
  tx: '0x8df7af775892fa56df35fc9a36bf4140b4124243c410222fa9cac6f0f2042a5e'
  to: '0xef9ad4bd204eace9d2b2a0f53326c7e83e8c49f9'
  ok: true
  says: round 13's claim transaction succeeded
  for:
  - evidence-3
- id: claimed-1
  call: '0xef9ad4bd204eace9d2b2a0f53326c7e83e8c49f9'
  fn: claimed(uint256)(bool)
  args:
  - 1
  is: true
  says: round 1 is claimed at the block
  for:
  - evidence-3
- id: claimed-2
  call: '0xef9ad4bd204eace9d2b2a0f53326c7e83e8c49f9'
  fn: claimed(uint256)(bool)
  args:
  - 2
  is: true
  says: round 2 is claimed at the block
  for:
  - evidence-3
- id: claimed-11
  call: '0xef9ad4bd204eace9d2b2a0f53326c7e83e8c49f9'
  fn: claimed(uint256)(bool)
  args:
  - 11
  is: true
  says: round 11 is claimed at the block
  for:
  - evidence-3
- id: claimed-12
  call: '0xef9ad4bd204eace9d2b2a0f53326c7e83e8c49f9'
  fn: claimed(uint256)(bool)
  args:
  - 12
  is: true
  says: round 12 is claimed at the block
  for:
  - evidence-3
- id: claimed-13
  call: '0xef9ad4bd204eace9d2b2a0f53326c7e83e8c49f9'
  fn: claimed(uint256)(bool)
  args:
  - 13
  is: true
  says: round 13 is claimed at the block
  for:
  - evidence-3
- id: parent-node
  call: '0xef9ad4bd204eace9d2b2a0f53326c7e83e8c49f9'
  fn: parentNode()(bytes32)
  is: '0xd691fc24bebbd56d1a2bbc9563517193a3feed7fa745e195b414234316411b68'
  says: the registrar's parent node is the namehash of the name its winners claim under
  for:
  - what
- id: ens-owner
  call: '0x00000000000c2e074ec69a0dfb2997ba6c7d2e1e'
  fn: owner(bytes32)(address)
  args:
  - '0xd691fc24bebbd56d1a2bbc9563517193a3feed7fa745e195b414234316411b68'
  is: '0x78ce6b714eb236801c38e3ce3e9d310aab58bc81'
  says: the name registry's owner of the parent name is 0x78ce at the block
  for:
  - what
- id: ens-owner-code
  code: '0x78ce6b714eb236801c38e3ce3e9d310aab58bc81'
  is: empty
  says: the parent name's owner is an account with no code, so it can sign
  for:
  - what
- id: ens-not-approved
  call: '0x00000000000c2e074ec69a0dfb2997ba6c7d2e1e'
  fn: isApprovedForAll(address,address)(bool)
  args:
  - '0x78ce6b714eb236801c38e3ce3e9d310aab58bc81'
  - '0xef9ad4bd204eace9d2b2a0f53326c7e83e8c49f9'
  is: false
  says: the parent name's owner has not approved the registrar at the block
  for:
  - what
- id: ens-refuses
  call: '0x00000000000c2e074ec69a0dfb2997ba6c7d2e1e'
  fn: setSubnodeRecord(bytes32,bytes32,address,address,uint64)
  args:
  - '0xd691fc24bebbd56d1a2bbc9563517193a3feed7fa745e195b414234316411b68'
  - '0x2d7aaaf95a96708b8753d10cbb0f06e41497327b44927b3892f9da8a7131e50c'
  - '0x091ae8ea981f7d8f257b531f63a81763276af3c4'
  - '0x231b0ee14048e9dccd1d247744d114a4eb5e8e63'
  - 0
  from: '0xef9ad4bd204eace9d2b2a0f53326c7e83e8c49f9'
  reverts: true
  says: the name registry refuses the registrar's subname write at the block
  for:
  - what
- id: ens-owner-then
  call: '0x00000000000c2e074ec69a0dfb2997ba6c7d2e1e'
  fn: owner(bytes32)(address)
  args:
  - '0xd691fc24bebbd56d1a2bbc9563517193a3feed7fa745e195b414234316411b68'
  is: '0x655f553ff96791c225c97a07691c1cc198a223c4'
  at: 25314621
  says: at block 25,314,621 the claim signer owned the parent name
  for:
  - notes
- id: ens-approved-then
  call: '0x00000000000c2e074ec69a0dfb2997ba6c7d2e1e'
  fn: isApprovedForAll(address,address)(bool)
  args:
  - '0x655f553ff96791c225c97a07691c1cc198a223c4'
  - '0xef9ad4bd204eace9d2b2a0f53326c7e83e8c49f9'
  is: true
  at: 25314621
  says: at block 25,314,621 the registrar was approved by the parent name's owner
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-ef9ad4bd, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-202, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: WinnerEnsClaimRegistrar (verified, not a proxy): claim() recovers an ECDSA voucher against the immutable
    claimSigner set only in the constructor (lines 27, 46, 71-72); no setter, no upgrade, no ERC-1271. The signer
    0x655f has no code and nonce 14 at the block; claims already revert because the parent name''s owner 0x78ce
    (EOA, nonce 0) has not approved the registrar, and can approve it again; rounds 1, 2, 11, 12, 13 are claimed.
    Winners submit vouchers and cannot make the signer vouch: unfixed third-party, INFORMATIONAL, impact liveness.
    Refuter agreed with non-blocking notes; settled kept unchanged.'
- who: "reader-202"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claims hold: claim() recovers an ECDSA voucher against the immutable claimSigner set only in the constructor, with no ERC-1271; winners submit vouchers and cannot make the signer vouch, so unfixed: third-party is right; claims revert now because the parent name owner has not approved the registrar, and that owner is an EOA."
  claims: "5a69bffa6cc35ee370b6829a7f31353ddc333bc554b22100b69eec768d3b5d47"
related: []
---

## What happens

The registrar lets winners claim a name with a voucher from its signer, set at deployment. If the signer's account takes real code, its vouchers stop recovering, and winners cannot make it vouch. Claims already revert: the name's owner has not approved the registrar, and can approve it again.

## Evidence

- [The verified source](https://etherscan.io/address/0xef9ad4bd204eace9d2b2a0f53326c7e83e8c49f9#code): the claim checks the voucher's signer against the claim signer, which the constructor sets.
- [The claim signer's account](https://etherscan.io/address/0x655f553ff96791c225c97a07691c1cc198a223c4) has no code and has sent 14 transactions.
- [Round 13's claim](https://etherscan.io/tx/0x8df7af775892fa56df35fc9a36bf4140b4124243c410222fa9cac6f0f2042a5e) succeeded; rounds 1, 2, 11, 12 and 13 are claimed.

## Reviewer notes

### Mechanism

claim (lines 52-85) reverts for a round already claimed (line 58) or a passed deadline (line 59), hashes the round, the label and msg.sender, and recovers the signer with ECDSA.recover (lines 66-71). It accepts only the immutable claimSigner, which the constructor sets (lines 27 and 46), and then writes the name through the name registry (lines 76-82). ECDSA.recover reverts when the recovery returns no address (ECDSA lines 124-126, 190-192, 276-277), so a claim signer with real code makes every claim fail at that step. The name registry refuses the registrar's write unless the parent name's owner has approved it. At the block the owner is an account with no code and the registrar is not approved, and the write reverts. The state changed after block 25,314,621, when the claim signer itself owned the parent name and the registrar was approved. Unfixed, third-party: winners submit the signer's voucher and lose the claim; claim calls nothing on the signer, so a winner cannot make it vouch.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: Gas: the recovery passes its gas to ecrecover (ECDSA line 190), so no fixed amount is the cause. A warm signer does not help while its account has real code and does not vouch.
- Ruled out: Vouch: claim makes no call to the signer (lines 71-82), so the signer's code cannot run first in the winner's transaction. Users who submit a fixed key's voucher cannot make it vouch (the owner's ruling, 2026-12-19).
- Ruled out: Setters and upgrades: the signer is immutable (line 27) and only the constructor writes it (line 46). The tool reads no proxy, no upgrade function and no admin.
- Ruled out: Signature scheme: ECDSA only, with no ERC-1271 branch (lines 71-72).
- Ruled out: Dormancy: the approval was true at block 25,314,621 and false at the block. The card states the dormancy; the owner, an account with no code, can approve the registrar again, so the path is not closed for good.
- Ruled out: Holdings: the tool reads 0 ETH and no priced token. The source has no payable function, receive, fallback or token transfer; no holding is claimed.
- Ruled out: Copies: the dossier lists no other address that runs this code.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
