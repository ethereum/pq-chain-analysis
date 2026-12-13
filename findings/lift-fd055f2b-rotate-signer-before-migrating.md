---
id: lift-fd055f2b-rotate-signer-before-migrating
format: 2
title: Lift mints stop if its signer key moves to real code before rotation
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer's account takes real code; the admin Safe can replace the signer
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfd055f2b47feba453cb7218b7ec365e74448ed75'
  name: Lift
  code: verified
  code_url: https://etherscan.io/address/0x2e351bb839452c72178b98aff66050186a285a6f#code
  proxy_of: '0x2e351bb839452c72178b98aff66050186a285a6f'
  copies: 1
  upgradeable: 'yes'
  admin: '0xa57ec3a618b6969a6b1fec2ef4bf54b2afc5ca30'
value:
  usd: 0
  whose: mixed
  basis: held
activity: {}
impact: liveness
action: Replace the signer with setSignerAddress before moving the signer key's account to real code.
evidence_level: source
checks:
- id: verify
  source: '0x2e351bb839452c72178b98aff66050186a285a6f'
  file: contracts/Lift.sol
  lines:
  - 409
  - 414
  has: ECDSAUpgradeable.recover(
  says: verify compares the stored signer with the address recovered by ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: gate
  source: '0x2e351bb839452c72178b98aff66050186a285a6f'
  file: contracts/Lift.sol
  lines:
  - 272
  - 287
  has: ) revert ProofInvalid();
  says: lift reverts unless verify accepts the signature
  for:
  - evidence-1
  - what
- id: setter
  source: '0x2e351bb839452c72178b98aff66050186a285a6f'
  file: contracts/Lift.sol
  lines:
  - 172
  - 179
  has: signer = _newSigner;
  says: setSignerAddress, gated by DEFAULT_ADMIN_ROLE, replaces the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ourend
  source: '0x2e351bb839452c72178b98aff66050186a285a6f'
  file: contracts/Lift.sol
  line: 78
  has: // Address used for signing hashes on our end
  says: the source says the signer key is the team's own
  for:
  - action
- id: pay
  source: '0x2e351bb839452c72178b98aff66050186a285a6f'
  file: contracts/Lift.sol
  lines:
  - 335
  - 339
  has: payable(ownerAddress).call{
  says: an ETH mint sends a third of the fee to the treasury and the rest to the Etch owner
  for:
  - whose
- id: role
  call: '0xfd055f2b47feba453cb7218b7ec365e74448ed75'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xa57ec3a618b6969a6b1fec2ef4bf54b2afc5ca30'
  is: true
  says: the Safe holds DEFAULT_ADMIN_ROLE, which setSignerAddress requires
  for:
  - action
  - evidence-2
  - justification
  - what
- id: threshold
  call: '0xa57ec3a618b6969a6b1fec2ef4bf54b2afc5ca30'
  fn: getThreshold()(uint256)
  is: 4
  says: the admin Safe needs 4 owner signatures
  for:
  - evidence-2
- id: signer
  call: '0xfd055f2b47feba453cb7218b7ec365e74448ed75'
  fn: signer()(address)
  is: '0x025cc1459d0313532332c14dd3c7c4d70dc60ea4'
  says: the stored signer key
  for:
  - what
- id: signercode
  code: '0x025cc1459d0313532332c14dd3c7c4d70dc60ea4'
  is: empty
  says: the signer account has no code at the block
  for:
  - what
- id: ethon
  call: '0xfd055f2b47feba453cb7218b7ec365e74448ed75'
  fn: liftEthPayments()(bool)
  is: true
  says: minting with ETH is on
  for:
  - what
- id: supply
  call: '0xfd055f2b47feba453cb7218b7ec365e74448ed75'
  fn: totalSupply()(uint256)
  is: 1651
  says: 1,651 Lifts have been minted
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xfd055f2b47feba453cb7218b7ec365e74448ed75'
  is: 0
  says: the proxy holds no ETH
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-fd055f2b, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-78, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Lift proxy: mints need an ECDSA signature from one stored signer, no ERC-1271; the admin Safe (4
    of 8) holding DEFAULT_ADMIN_ROLE replaces it with setSignerAddress. PQ-17 migration notice, INFORMATIONAL; whose
    mixed (fees split between treasury and Etch owner). Refuter agreed; no corrections.'
- who: "reader-78"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check passes; one stored signer replaceable by the admin Safe, a migration notice at INFORMATIONAL."
  claims: "f2f8181acf6ecd5fad2b4380da45a691a5110bd34af78ce1b10e730e479d8b09"
related: []
---

## What happens

Lift mints an NFT only with a signature from one stored signer key, checked with ECDSA; ETH minting is on and 1,651 Lifts exist. If that key's account takes real code, every mint fails until the admin Safe replaces the signer; an EIP-7702 delegation keeps working.

## Evidence

- [verify](https://etherscan.io/address/0x2e351bb839452c72178b98aff66050186a285a6f#code) compares the stored signer with the ECDSA-recovered address; the private lift step behind every mint calls it.
- [setSignerAddress](https://etherscan.io/address/0x2e351bb839452c72178b98aff66050186a285a6f#code) replaces the signer; its admin role is held by a 4-of-8 [Safe](https://etherscan.io/address/0xa57ec3a618b6969a6b1fec2ef4bf54b2afc5ca30).

## Reviewer notes

### Mechanism

mintLiftEth, mintLiftErc20 and mintLiftBurn each call the private lift (lines 261-309), which reverts with ProofInvalid unless verify (lines 404-415) returns true. verify recovers the signer of the eth-signed hash of recipient, etch id, multiplier, gift, media id, expiry and caller with ECDSAUpgradeable.recover and compares it with the stored signer. There is no ERC-1271 path. setSignerAddress (lines 172-179), gated by DEFAULT_ADMIN_ROLE, writes a new non-zero signer. At block 26,438,999 the signer 0x025c...0ea4 has no code and nonce 0; DEFAULT_ADMIN_ROLE is held by the Safe 0xa57e...ca30 (version 1.3.0, threshold 4 of 8 owners), which is also owner(). ETH payments are on, ERC-20 and burn payments are off. Payments are forwarded during the mint: a third of the fee to the treasury and the rest to the Etch owner (lines 335-339), so the proxy holds no ETH at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: verify (lines 404-415) has none.
- Ruled out: a mint without the signature: _mint is called only in lift (line 298), and lift always calls verify.
- Ruled out: a fixed gas amount: the code uses OpenZeppelin ECDSA recover, which forwards all gas to the precompile.
- Ruled out: the key unset or already a contract: signer() is 0x025c...0ea4, with no code at the block.
- Ruled out: an unused address: totalSupply is 1,651 and ETH payments are on at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
