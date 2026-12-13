---
id: mintinggateway-57bd330f-rotate-signer-before-migrating
format: 2
title: Argon gateway council and minting keys need rotating before taking real code
status: confirmed
severity: INFORMATIONAL
justification: Council and minting-authority keys sign with ECDSA; one whose account takes real code stops counting
  until replaced.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x57bd330f43e03665564734cc7518541157b8a0af'
  name: MintingGateway
  project: argon
  code: verified
  code_url: https://etherscan.io/address/0x3564eb5e11033d43ffff8edb58dd3d23eb932f00#code
  proxy_of: '0x3564eb5e11033d43ffff8edb58dd3d23eb932f00'
  copies: 1
  upgradeable: 'yes'
  admin: '0x6e65c2f1ca13aa8a9299cfe5552aad844d748b11'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace any council or minting-authority key before its holder moves that account to real code; the owner
  can replace the council directly.
evidence_level: source
checks:
- id: recover
  source: '0x3564eb5e11033d43ffff8edb58dd3d23eb932f00'
  file: project/contracts/MintingGateway.sol
  line: 723
  has: address signingKey = ECDSA.recoverCalldata(
  says: each transfer-out authorization is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: collateral
  source: '0x3564eb5e11033d43ffff8edb58dd3d23eb932f00'
  file: project/contracts/MintingGateway.sol
  lines:
  - 737
  - 738
  has: collateralRemaining = mintingAuthorityCollateralRemaining[signingKey];
  says: the recovered key must hold collateral in a stored mapping
  for:
  - evidence-1
  - what
- id: capacity
  source: '0x3564eb5e11033d43ffff8edb58dd3d23eb932f00'
  file: project/contracts/MintingGateway.sol
  lines:
  - 739
  - 744
  has: revert MintingAuthorityTransferCapacityExceeded(signingKey);
  says: a key with too little stored collateral cannot authorize a transfer
  for:
  - evidence-1
  - what
- id: mint
  source: '0x3564eb5e11033d43ffff8edb58dd3d23eb932f00'
  file: project/contracts/MintingGateway.sol
  line: 786
  has: ICanonicalToken(request.token).mint(
  says: finalizing a transfer out mints the canonical token to the recipient
  for:
  - evidence-1
  - what
- id: burn
  source: '0x3564eb5e11033d43ffff8edb58dd3d23eb932f00'
  file: project/contracts/MintingGateway.sol
  line: 667
  has: ICanonicalToken(token).burnFrom(msg.sender, tokenAmount);
  says: starting a transfer to Argon burns the sender's tokens
  for:
  - what
- id: council-recover
  source: '0x3564eb5e11033d43ffff8edb58dd3d23eb932f00'
  file: project/contracts/MintingGateway.sol
  line: 1061
  has: address signer = ECDSA.recover(signedApprovalHash, signatures[index]);
  says: council signatures are recovered with ECDSA
  for:
  - evidence-2
  - justification
  - what
- id: council-match
  source: '0x3564eb5e11033d43ffff8edb58dd3d23eb932f00'
  file: project/contracts/MintingGateway.sol
  lines:
  - 1064
  - 1069
  has: revert InvalidGlobalIssuanceCouncilMember(index);
  says: a recovered signer must be one of the stored council signers
  for:
  - evidence-2
  - what
- id: border
  source: '0x3564eb5e11033d43ffff8edb58dd3d23eb932f00'
  file: project/contracts/MintingGateway.sol
  lines:
  - 560
  - 571
  has: _requireCouncilQuorum(
  says: a batch is applied only after the council quorum signs its chained hash
  for:
  - evidence-2
  - what
- id: rotate
  source: '0x3564eb5e11033d43ffff8edb58dd3d23eb932f00'
  file: project/contracts/MintingGateway.sol
  lines:
  - 487
  - 492
  has: GatewayUpdateKind.GlobalIssuanceCouncilRotate
  says: a council rotation is applied through the queued updates
  for:
  - action
  - evidence-2
  - what
- id: activate
  source: '0x3564eb5e11033d43ffff8edb58dd3d23eb932f00'
  file: project/contracts/MintingGateway.sol
  line: 970
  has: mintingAuthorityCollateralRemaining[target.signingKey] = MintingCollateral({
  says: an activation stores collateral for a new signing key
  for:
  - action
  - justification
  - what
- id: deactivate
  source: '0x3564eb5e11033d43ffff8edb58dd3d23eb932f00'
  file: project/contracts/MintingGateway.sol
  line: 1022
  has: delete mintingAuthorityCollateralRemaining[target.signingKey];
  says: a deactivation removes a signing key
  for:
  - action
  - justification
  - what
- id: force
  source: '0x3564eb5e11033d43ffff8edb58dd3d23eb932f00'
  file: project/contracts/MintingGateway.sol
  lines:
  - 416
  - 419
  has: function forceUpdateActiveCouncil(
  says: the owner can replace the council snapshot without signatures
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x57bd330f43e03665564734cc7518541157b8a0af'
  fn: owner()(address)
  is: '0xb110f722941be00368afcdc026ae877d153b39f2'
  says: the owner is set at the block
  for:
  - action
  - evidence-2
- id: owner-code
  code: '0xb110f722941be00368afcdc026ae877d153b39f2'
  is: contract
  says: the owner is a contract, so it acts through its own logic
  for:
  - notes
- id: owner-live
  nonce: '0xb110f722941be00368afcdc026ae877d153b39f2'
  min: 1
  says: the owner account has sent a transaction
  for:
  - notes
- id: council-state
  call: '0x57bd330f43e03665564734cc7518541157b8a0af'
  fn: globalIssuanceCouncil()(uint256,uint256,bytes32,uint128)
  is:
  - 6749430419
  - 2
  - '0x3bda87f4eac3d4521d6f918cccd24a20debf62d1c01ac531bec5011e0cd3f46a'
  - 3145714
  says: the council is bootstrapped with 2 members and total weight 6,749,430,419
  for:
  - notes
- id: approvals
  call: '0x57bd330f43e03665564734cc7518541157b8a0af'
  fn: argonApprovalsNonce()(uint64)
  is: 23
  says: 23 council-approved queue items have been applied
  for:
  - notes
- id: activity
  call: '0x57bd330f43e03665564734cc7518541157b8a0af'
  fn: gatewayActivityNonce()(uint64)
  is: 603
  says: 603 gateway activities are recorded
  for:
  - notes
- id: paused
  call: '0x57bd330f43e03665564734cc7518541157b8a0af'
  fn: paused()(bool)
  is: false
  says: the gateway is not paused
  for:
  - notes
- id: no-1271
  bytecode: '0x3564eb5e11033d43ffff8edb58dd3d23eb932f00'
  has: 1626ba7e
  absent: true
  says: the code has no ERC-1271 signature check
  for:
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0x3564eb5e11033d43ffff8edb58dd3d23eb932f00'
  has: 20c13b0b
  absent: true
  says: the code has no legacy ERC-1271 signature check
  for:
  - what
- id: team
  source: '0x3564eb5e11033d43ffff8edb58dd3d23eb932f00'
  file: project/contracts/MintingGateway.sol
  line: 12
  has: '@author Argon Protocol'
  says: 'the verified source names the team: @author Argon Protocol'
  for:
  - project
- id: name
  source: '0x3564eb5e11033d43ffff8edb58dd3d23eb932f00'
  file: project/contracts/MintingGateway.sol
  line: 14
  has: contract MintingGateway is Initializable, OwnableUpgradeable, PausableUpgradeable
  says: the code declares the contract MintingGateway
  for:
  - name
- id: token-argn
  call: '0xf3d6b714dc93bc6c44bc766cc92f4a0d99344932'
  fn: gateway()(address)
  is: '0x57bd330f43e03665564734cc7518541157b8a0af'
  says: the Argon token mints and burns only through this gateway
  for:
  - evidence-3
  - what
- id: token-argnot
  call: '0x6b93a120829558c18f8cd54a96e8024ef973ce52'
  fn: gateway()(address)
  is: '0x57bd330f43e03665564734cc7518541157b8a0af'
  says: the Argonot token mints and burns only through this gateway
  for:
  - evidence-3
  - what
- id: supply-argn
  call: '0xf3d6b714dc93bc6c44bc766cc92f4a0d99344932'
  fn: totalSupply()(uint256)
  is: '146146447152646286913415'
  says: ARGN supply at the block
  for:
  - notes
- id: supply-argnot
  call: '0x6b93a120829558c18f8cd54a96e8024ef973ce52'
  fn: totalSupply()(uint256)
  is: '72098474725739079708060'
  says: ARGNOT supply at the block
  for:
  - notes
- id: only-token
  source: '0x3564eb5e11033d43ffff8edb58dd3d23eb932f00'
  file: project/contracts/MintingGateway.sol
  lines:
  - 1324
  - 1328
  has: if (token != argonToken && token != argonotToken) revert UnsupportedToken(token);
  says: only the two canonical tokens can be moved
  for:
  - what
- id: ecrecover
  source: '0x3564eb5e11033d43ffff8edb58dd3d23eb932f00'
  file: npm/@openzeppelin/contracts@5.6.1/utils/cryptography/ECDSA.sol
  line: 190
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls the precompile with all gas, no fixed amount
  for:
  - notes
- id: impl
  storage: '0x57bd330f43e03665564734cc7518541157b8a0af'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000003564eb5e11033d43ffff8edb58dd3d23eb932f00'
  says: the proxy runs 0x3564eb5e
  for:
  - notes
- id: mint-only-gateway
  source: '0x6b93a120829558c18f8cd54a96e8024ef973ce52'
  file: project/contracts/CanonicalMintableBurnableERC20.sol
  lines:
  - 37
  - 39
  has: function mint(address to, uint256 amount) external onlyGateway {
  says: only the gateway can mint the canonical token
  for:
  - evidence-3
- id: tx-use
  tx: '0x442f28733ef6b465a93ce28bac7c92f3b4d7b475499878c482db0e649028d329'
  to: '0x57bd330f43e03665564734cc7518541157b8a0af'
  ok: true
  says: a real transfer to Argon went through this gateway
  for:
  - notes
- id: symbol-argn
  call: '0xf3d6b714dc93bc6c44bc766cc92f4a0d99344932'
  fn: symbol()(string)
  is: ARGN
  says: the Argon token's symbol is ARGN
  for:
  - what
- id: symbol-argnot
  call: '0x6b93a120829558c18f8cd54a96e8024ef973ce52'
  fn: symbol()(string)
  is: ARGNOT
  says: the Argonot token's symbol is ARGNOT
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-57bd330f, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-62, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: MintingGateway (Argon), a 1,059-byte proxy at 0x57bd330f running 0x3564eb5e: transfer-out authorizations
    and queued council updates are accepted only on ECDSA signatures of stored keys, with no ERC-1271 path and no
    fixed gas, so a council or minting-authority key whose account takes real code stops counting until replaced.
    Both key sets are replaceable: the owner, a live 2-of-3 Safe (threshold 2, nonce 1), can replace the council
    directly, and minting authorities go through council-signed queued activate and deactivate calls. The card does
    not claim which minting authorities are active, because no available read lists logs; the gateway is in use
    (23 queue items, 603 activities, not paused) while 90-day activity is not established. The proxy''s own verified
    bundle carries a different MintingGateway.sol (one-authority deactivation), while the deployed code at 0x3564eb5e
    matches the implementation source the card cites (batch-cap getters present). A user''s own permit on startTransferToArgon
    is a third, user-side path and a different root issue. The refuter agreed. INFORMATIONAL, liveness.'
- who: "reader-62"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Both signature paths recover with ECDSA and check stored keys or council quorum, no ERC-1271 or fixed gas exists, and both key sets are replaceable (owner Safe for the council, council-signed queued calls for authorities)."
  claims: "62968c3df80687f177842e2b623e0f711d3374b6fb3ac92174c79b5aa832f86f"
related: []
---

## What happens

This gateway mints and burns Argon and Argonot tokens for transfers with Argon. Transfers from Argon need ECDSA signatures of keys with stored collateral; updates need council quorum signatures. A key whose account takes real code stops counting until replaced; an EIP-7702 delegation works.

## Evidence

- [finalizeTransferOutOfArgon](https://etherscan.io/address/0x3564eb5e11033d43ffff8edb58dd3d23eb932f00#code) recovers each authorization with ECDSA and checks the signer's stored collateral.
- [applyGatewayUpdates](https://etherscan.io/address/0x3564eb5e11033d43ffff8edb58dd3d23eb932f00#code) recovers council signatures with ECDSA, and the owner can replace the council outright.
- [The Argonot token](https://etherscan.io/address/0x6b93a120829558c18f8cd54a96e8024ef973ce52#code) mints and burns only through this gateway, and the Argon token does the same.

## Reviewer notes

### Mechanism

finalizeTransferOutOfArgon (689-804) recovers each MintingAuthorization with ECDSA.recoverCalldata (723), requires increasing keys (733-735), reads mintingAuthorityCollateralRemaining[signingKey] and reverts when the stored collateral is short (737-744), subtracts it, requires the sum to cover the request and mints (759-788). applyGatewayUpdates (445-505) applies queued items whose hashes chain to the previous one; at each border (every rotation, the batch's last) _requireCouncilBorderSignatures (554-572) calls _requireCouncilQuorum (1331-1351), which counts ECDSA signatures in _countCouncilApprovals (1050-1078): each is recovered (1061) and must be a stored council signer (1064-1069), quorum at 90% of weight, or 80% with at most two unsigned (1101-1114). The same call replaces keys: council rotation (487-492, 887-942), MintingAuthorityActivate (945-1003, collateral stored at 970) and Deactivate (1007-1047, deleted at 1022). forceUpdateActiveCouncil (416-437, onlyOwner) replaces the council without signatures; the owner 0xB110f722 is a contract. Neither recovery asks a signer with code through ERC-1271 (both selectors absent from the code). At the block the proxy 0x57bd330f runs this code, is not paused, has applied 23 queue items and recorded 603 activities, and its council has 2 members weighing 6,749,430,419. It holds no ETH or priced token at the block; both canonical tokens mint and burn only through it.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: both recoveries use OpenZeppelin ECDSA (723, 1061); neither isValidSignature selector is in the code.
- Ruled out: an unused implementation: the proxy is in use at the block (23 queue items, 603 activities, not paused) and its EIP-1967 slot names 0x3564eb5e.
- Ruled out: an unset key: the council is bootstrapped (2 members, weight 6,749,430,419). No read available to me lists the active minting authorities, so the card rests on the code path, not on which are active.
- Ruled out: a break with nobody migrating: ECDSA.recover gives the precompile all gas (ECDSA.sol 190), so no fixed amount fails on activation day; no replay here fails under EIP-8151 alone.
- Ruled out: a rated rechecked signature: both signatures are checked in the call that applies them (the update, the mint), and a transfer-out authorization expires at request.validUntilBlock and can then be cancelled, so no earlier reliance is voided; a notice, not PQ-15.
- Ruled out: the sender's permit in startTransferToArgon (666): the token's own permit path, filed for ARGNOT as argonottoken-6b93a120-signed-shortcut-lost.
- Ruled out: a duplicate: no card covers 0x57bd330f or 0x3564eb5e; the ARGNOT card names the gateway only as that token's minter.
- Ruled out: other copies: the dossier lists none; the card is this proxy alone.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
