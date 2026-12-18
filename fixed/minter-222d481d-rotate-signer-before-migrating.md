---
id: minter-222d481d-rotate-signer-before-migrating
format: 2
title: Minter's waitlist mints stop if its signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer moves to real code, and the admin can add a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x222d481d14443e463a68dbfb1f93a924f7eeb6f9'
  name: Minter
  code: verified
  code_url: https://etherscan.io/address/0x222d481d14443e463a68dbfb1f93a924f7eeb6f9#code
  copies: 3
  family: 471038ebe267234e5ef1cb74bfa3bea5
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Add a new waitlist signer with addSigner before the current signer's account moves to real code.
evidence_level: source
checks:
- id: recover
  source: '0x222d481d14443e463a68dbfb1f93a924f7eeb6f9'
  file: contracts/Minter.sol
  line: 213
  has: address signer = ECDSA.recover(digest, _signature);
  says: the waitlist pass signer is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: role
  source: '0x222d481d14443e463a68dbfb1f93a924f7eeb6f9'
  file: contracts/Minter.sol
  line: 215
  has: return hasRole(SIGNER_ROLE, signer);
  says: a pass counts only when its recovered signer holds the signer role
  for:
  - evidence-1
  - justification
  - what
- id: private
  source: '0x222d481d14443e463a68dbfb1f93a924f7eeb6f9'
  file: contracts/Minter.sol
  lines:
  - 141
  - 142
  has: require(verifyTypedDataHash(domainSeparator, _waitlist, _signature), "bad sig");
  says: privateMint requires a valid signed waitlist pass
  for:
  - what
- id: addsigner
  source: '0x222d481d14443e463a68dbfb1f93a924f7eeb6f9'
  file: contracts/Minter.sol
  lines:
  - 84
  - 86
  has: function addSigner(address _signer) external onlyRole(DEFAULT_ADMIN_ROLE) {
  says: the admin grants the signer role to a new key with addSigner
  for:
  - action
  - justification
- id: setstage
  source: '0x222d481d14443e463a68dbfb1f93a924f7eeb6f9'
  file: contracts/Minter.sol
  lines:
  - 112
  - 114
  has: function setStage(Stage _stage) public onlyRole(DEFAULT_ADMIN_ROLE) {
  says: the admin can set the sale stage, including back to private
  for:
  - what
- id: stage
  call: '0x222d481d14443e463a68dbfb1f93a924f7eeb6f9'
  fn: stage()(uint8)
  is: '2'
  says: the contract is in stage 2, the public sale
  for:
  - evidence-2
  - what
- id: closed
  call: '0x222d481d14443e463a68dbfb1f93a924f7eeb6f9'
  data: '0xb072d738000000000000000000000000000000000000000000000000000000000000000100000000000000000000000011111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: bad stage
  says: a privateMint call reverts with bad stage at the block
  for:
  - evidence-2
  - what
- id: admin
  call: '0x222d481d14443e463a68dbfb1f93a924f7eeb6f9'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x1e5fac5151e7d6db73a0aa7d740e9fd7063d6dbb'
  is: true
  says: 0x1e5fac51 holds the default admin role
  for:
  - action
  - justification
  - what
- id: adminlive
  nonce: '0x1e5fac5151e7d6db73a0aa7d740e9fd7063d6dbb'
  is: 29
  says: the admin account has sent 29 transactions
  for:
  - justification
  - what
- id: admincode
  code: '0x1e5fac5151e7d6db73a0aa7d740e9fd7063d6dbb'
  is: empty
  says: the admin account holds no code at the block
  for:
  - justification
  - what
- id: tokenrole
  call: '0xbf94fd74a771732c1b004621e0fd052475dec16d'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0x222d481d14443e463a68dbfb1f93a924f7eeb6f9'
  is: true
  says: the token it mints still grants this contract its minter role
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
- who: r-222d481d, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-142, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Minter: waitlist passes in privateMint are checked with ECDSA against SIGNER_ROLE holders (0x59a832ef
    holds it, no code, 49 transactions), no ERC-1271; the private stage is closed at the block (stage 2) and the
    admin (no code, nonce 29) can reopen it with setStage and add signers, so the path is dormant. Migration notice,
    PQ-17, INFORMATIONAL. Refuter agreed; no correction.'
- who: "reader-142"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ECDSA signer must hold SIGNER_ROLE (Minter.sol:213-215, no ERC-1271); privateMint reverts bad stage at stage 2, setStage/addSigner held by live EOA admin"
  claims: "2f8e1a938f78c5d8282bc1d732aae639970fb7af04d0464f29997f771e9985f4"
related: []
---

## What happens

This contract mints tokens. Its private sale accepts only waitlist passes signed by a key holding the signer role. If that key's account moves to real code, its passes stop counting; an EIP-7702 delegation keeps working. The private sale is closed at the block; the admin can reopen it.

## Evidence

- [verifyTypedDataHash](https://etherscan.io/address/0x222d481d14443e463a68dbfb1f93a924f7eeb6f9#code) recovers the pass signer with ECDSA and accepts it only if it holds the signer role.
- [privateMint](https://etherscan.io/address/0x222d481d14443e463a68dbfb1f93a924f7eeb6f9#code) reverts with "bad stage" at the block, as the contract is in its public stage.

## Reviewer notes

### Mechanism

privateMint and privateMintERC20 (Minter.sol, lines 141-152 and 183-193) call verifyTypedDataHash (lines 211-216), which recovers the EIP-712 Waitlist pass with OpenZeppelin ECDSA.recover and returns hasRole(SIGNER_ROLE, signer). Both run only in stage PRIVATE (passingStage, lines 205-207) and when not paused. At the block stage() is 2 (PUBLIC), paused() is false, and a privateMint call reverts with bad stage. setStage (line 112) lets DEFAULT_ADMIN_ROLE reopen the private stage; 0x1e5fac51, an account with no code and nonce 29, holds that role. addSigner (lines 84-86) grants SIGNER_ROLE; the admin can also revoke roles. The token 0xbf94fd74 still grants this contract its minter role, so a reopened sale would mint. Who holds SIGNER_ROLE is not read: the role is not enumerable without logs. The public sale (publicMint) takes no signature.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: verifyTypedDataHash has none (lines 211-216).
- Ruled out: a closed path: the private stage is off, but setStage reopens it and the admin account has no code and has sent transactions.
- Ruled out: a direct path for buyers: minterPrivateMint (line 155) mints without a pass but only for MINTER_ROLE holders, not for buyers.
- Ruled out: proxies or copies running this code: none listed in the dossier; the address is not a proxy and runs its own code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
