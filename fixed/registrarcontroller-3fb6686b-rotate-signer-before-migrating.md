---
id: registrarcontroller-3fb6686b-rotate-signer-before-migrating
format: 2
title: A .lit name registrar's whitelist key must rotate before taking real code
status: confirmed
severity: INFORMATIONAL
justification: Whitelist signatures stop counting if the signing key moves to real code; the owner can set a new
  key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3fb6686b4bb3a36006da707e534fd9fbdd54f982'
  name: RegistrarController
  code: verified
  code_url: https://etherscan.io/address/0x3fb6686b4bb3a36006da707e534fd9fbdd54f982#code
  copies: 4
  family: fed3c4f6f086040f3870776a946dfb25
  upgradeable: 'no'
  admin: '0x534e0f23e85109a3e7295d5dd43c07ea590b8890'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Set new whitelist signers with setWhitelistAuthorizer and setFreeWhitelistAuthorizer before moving the signing
  key to real code.
evidence_level: source
checks:
- id: recover
  source: '0x3fb6686b4bb3a36006da707e534fd9fbdd54f982'
  file: src/registrar/Registrar.sol
  line: 590
  has: return ECDSA.recover(payloadHash, signature);
  says: the signer is recovered with ECDSA only
  for:
  - evidence-1
  - justification
  - what
- id: cmp-paid
  source: '0x3fb6686b4bb3a36006da707e534fd9fbdd54f982'
  file: src/registrar/Registrar.sol
  line: 550
  has: signer != whitelistAuthorizer) revert InvalidSignature();
  says: a whitelist registration needs the stored whitelist authorizer's signature
  for:
  - evidence-1
  - justification
  - what
- id: cmp-free
  source: '0x3fb6686b4bb3a36006da707e534fd9fbdd54f982'
  file: src/registrar/Registrar.sol
  line: 579
  has: signer != freeWhitelistAuthorizer) revert InvalidSignature();
  says: a free registration needs the stored free whitelist authorizer's signature
  for:
  - evidence-1
  - justification
  - what
- id: set-auth
  source: '0x3fb6686b4bb3a36006da707e534fd9fbdd54f982'
  file: src/registrar/Registrar.sol
  lines:
  - 702
  - 710
  has: function setFreeWhitelistAuthorizer(address _freeWhitelistAuthorizer) external onlyOwner {
  says: the owner can replace both authorizers
  for:
  - action
  - evidence-2
  - justification
  - what
- id: public
  source: '0x3fb6686b4bb3a36006da707e534fd9fbdd54f982'
  file: src/registrar/Registrar.sol
  lines:
  - 417
  - 420
  has: function register(RegisterRequest calldata request) public payable publicSaleLive {
  says: paid public registration needs no signature, only the public sale to be live
  for:
  - what
- id: launch
  call: '0x3fb6686b4bb3a36006da707e534fd9fbdd54f982'
  fn: launchTime()(uint256)
  is: '0'
  says: launchTime is 0, so the public sale is live
  for:
  - what
- id: mint-owner
  source: '0x3fb6686b4bb3a36006da707e534fd9fbdd54f982'
  file: src/registrar/Registrar.sol
  lines:
  - 635
  - 637
  has: uint256(keccak256(bytes(request.name))), request.owner, request.duration, request.resolver, 0
  says: a registration mints the name to the user named in the request
  for:
  - notes
- id: root
  call: '0x3fb6686b4bb3a36006da707e534fd9fbdd54f982'
  fn: rootName()(string)
  is: .lit
  says: the controller registers .lit names
  for:
  - what
- id: owner
  call: '0x3fb6686b4bb3a36006da707e534fd9fbdd54f982'
  fn: owner()(address)
  is: '0x534e0f23e85109a3e7295d5dd43c07ea590b8890'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-eoa
  code: '0x534e0f23e85109a3e7295d5dd43c07ea590b8890'
  is: empty
  says: the owner and signing key has no code at the block
  for:
  - justification
- id: owner-nonce
  nonce: '0x534e0f23e85109a3e7295d5dd43c07ea590b8890'
  is: 44
  says: the owner key has sent 44 transactions
  for:
  - notes
- id: auth-paid
  call: '0x3fb6686b4bb3a36006da707e534fd9fbdd54f982'
  fn: getWhitelistAuthorizer()(address)
  is: '0x534e0f23e85109a3e7295d5dd43c07ea590b8890'
  says: the whitelist authorizer is the owner's address
  for:
  - action
  - what
- id: auth-free
  call: '0x3fb6686b4bb3a36006da707e534fd9fbdd54f982'
  fn: getFreeWhitelistAuthorizer()(address)
  is: '0x534e0f23e85109a3e7295d5dd43c07ea590b8890'
  says: the free whitelist authorizer is the owner's address
  for:
  - action
  - what
- id: minter
  call: '0x3fb6686b4bb3a36006da707e534fd9fbdd54f982'
  fn: getReservedNamesMinter()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no reserved names minter is set
  for:
  - notes
- id: controller
  call: '0xa649505a045a888a24299c4aea7a9ea9c568dd22'
  fn: controllers(address)(bool)
  args:
  - '0x3fb6686b4bb3a36006da707e534fd9fbdd54f982'
  is: 'true'
  says: the base registrar accepts this address as a controller
  for:
  - notes
- id: base-live
  call: '0x524bba09e5a8263ac6f56e89d294fc3edf6a1ad3'
  fn: owner(bytes32)(address)
  args:
  - '0xf1e6ab3132ba6ec0b062a81cc736e9da53d117fdb64c7e18265a9686e597ceec'
  is: '0xa649505a045a888a24299c4aea7a9ea9c568dd22'
  says: the base registrar owns the .lit node, so registration is live
  for:
  - notes
- id: base-imm
  bytecode: '0x3fb6686b4bb3a36006da707e534fd9fbdd54f982'
  has: a649505a045a888a24299c4aea7a9ea9c568dd22
  says: the controller's code holds the base registrar's address
  for:
  - notes
- id: name
  source: '0x3fb6686b4bb3a36006da707e534fd9fbdd54f982'
  file: src/registrar/Registrar.sol
  line: 22
  has: contract RegistrarController is Ownable, ReentrancyGuard {
  says: the contract's name in its verified source
  for:
  - name
- id: withdraw
  source: '0x3fb6686b4bb3a36006da707e534fd9fbdd54f982'
  file: src/registrar/Registrar.sol
  line: 686
  has: '(bool sent,) = payable(paymentReceiver).call{value: (address(this).balance)}("");'
  says: the ETH the controller collects goes to the team's paymentReceiver
  for:
  - whose
- id: refund
  source: '0x3fb6686b4bb3a36006da707e534fd9fbdd54f982'
  file: src/registrar/Registrar.sol
  line: 479
  has: _refundExcessEth(price);
  says: a buyer's overpayment is refunded in the same call
  for:
  - whose
- id: ethbal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x3fb6686b4bb3a36006da707e534fd9fbdd54f982'
  is: 0
  says: the controller holds no ETH at the block
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-3fb6686b, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: refuted
  note: 'disagree: whose: the card says users'' funds, but the contract only holds registration fees that withdrawETH
    pays to the team''s paymentReceiver (excess is refunded at once); whose should be operator (the card was edited
    after this answer)'
- who: reader-47, the reader who settled the row (also its author)
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: .lit RegistrarController (verified): whitelist and free registrations pass only when plain ECDSA
    recovers the stored authorizer keys, no ERC-1271; both are the owner''s address (no code, nonce 44), which can
    replace them with setWhitelistAuthorizer and setFreeWhitelistAuthorizer. Live: the base registrar accepts this
    controller and a wrongly signed free registration fails only on the signature. INFORMATIONAL migration notice
    (PQ-17), re-rated from LOW. Refuter''s objection upheld: whose is operator, not users (overpayment is refunded
    in the call and withdrawETH sends the fees to the team''s paymentReceiver; 0 ETH held); reader added checks
    for both lines and the balance.'
- who: "reader-47"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: recover/cmp-paid/cmp-free (lines 550, 579, 590) and set-auth settle the signer check; launch, controller and base-live state it live; withdraw, refund and ethbal 0 back whose operator."
  claims: "236714a0400fc8831b997ee97e0509064cfbd4bbeb0da254cfa54dfc6865f3c9"
related: []
---

## What happens

This controller registers .lit names. Whitelist and free registrations need a signature from one stored key, the owner's address. If that account takes real code, those signatures fail until the owner sets a new key; an EIP-7702 delegation keeps working, and paid public registration stays open.

## Evidence

- [whitelistFreeRegister and whitelistRegister](https://etherscan.io/address/0x3fb6686b4bb3a36006da707e534fd9fbdd54f982#code) recover the signer with ECDSA and require it to equal the stored authorizer.
- The owner can replace both authorizers with [setWhitelistAuthorizer and setFreeWhitelistAuthorizer](https://etherscan.io/address/0x3fb6686b4bb3a36006da707e534fd9fbdd54f982#code).

## Reviewer notes

### Mechanism

whitelistRegister (lines 429-433) and whitelistFreeRegister (439-450) hash the request as a personal message, recover the signer with OpenZeppelin ECDSA.recover (line 590, ecrecover only, no ERC-1271), and revert unless it equals whitelistAuthorizer (line 550) or freeWhitelistAuthorizer (line 579). Both are stored and replaceable by onlyOwner setters (lines 702-710). At the block both authorizers and owner() are 0x534e0f23e85109a3e7295d5dd43c07ea590b8890, an account without code (nonce 44). Guards on the path, read at the block: launchTime is 0 so public register is open beside it; the base registrar 0xa649505a045a888a24299c4aea7a9ea9c568dd22 lists this address as a controller and is live (the registry owner of its base node is the base registrar itself); per-signature replay and per-sender round and free-mint counters only limit each signature. The path is live. Owner-only setters are called by msg.sender, so the owner keeps them after moving to code.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 or code-size branch: getSignerFromSignature calls only ECDSA.recover (lines 589-591).
- Ruled out: a closed path: no pause; the base registrar accepts this controller and is live at the block; launchTime 0.
- Ruled out: a direct path for free registration: register is paid (lines 417-420, 474-480); reservedRegister needs reservedNamesMinter, which is the zero address at the block.
- Ruled out: a rated issue: the signature is checked in the same call that uses it, and no fixed gas is given to the precompile (OpenZeppelin ecrecover forwards all gas).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
