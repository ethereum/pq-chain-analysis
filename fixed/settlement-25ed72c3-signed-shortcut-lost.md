---
id: settlement-25ed72c3-signed-shortcut-lost
format: 2
title: ECDSA-signed swap orders stop working for owners with real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if an owner moves its account to real code; it can still trade by pre-signing on chain
  or by ERC-1271.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x25ed72c3f671b626810a6db597dcfd50f215a423'
  name: Settlement
  project: okx
  code: verified
  code_url: https://etherscan.io/address/0x25ed72c3f671b626810a6db597dcfd50f215a423#code
  copies: 1
  admin: '0xace2b3e7c752d5debca72210141d464371b3b9b1'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 10163
impact: liveness
action: Tell users to place orders by setPreSignature or an ERC-1271 signature before moving their accounts to real
  code.
evidence_level: source
checks:
- id: domain
  source: '0x25ed72c3f671b626810a6db597dcfd50f215a423'
  file: src/mixins/Signing.sol
  line: 36
  has: keccak256("OKX Intent Swap")
  says: the contract's EIP-712 domain names it OKX Intent Swap
  for:
  - project
  - what
- id: ecdsa
  source: '0x25ed72c3f671b626810a6db597dcfd50f215a423'
  file: src/mixins/Signing.sol
  lines:
  - 199
  - 200
  has: signer = ecrecover(message, v, r, s);
  says: the EIP-712 and eth_sign schemes recover the signer with ecrecover and reject an empty result
  for:
  - evidence-1
  - justification
  - what
- id: owner-match
  source: '0x25ed72c3f671b626810a6db597dcfd50f215a423'
  file: src/mixins/Signing.sol
  line: 128
  has: require(order.owner == owner, "owner mismatch");
  says: the recovered signer must be the order's owner
  for:
  - evidence-1
  - what
- id: presign
  source: '0x25ed72c3f671b626810a6db597dcfd50f215a423'
  file: src/mixins/Signing.sol
  lines:
  - 92
  - 96
  has: require(owner == msg.sender, "cannot presign order");
  says: the order's owner pre-signs its order by calling setPreSignature itself
  for:
  - action
  - evidence-2
  - justification
  - what
- id: presign-use
  source: '0x25ed72c3f671b626810a6db597dcfd50f215a423'
  file: src/mixins/Signing.sol
  line: 322
  has: require(preSignature[orderUid] == PRE_SIGNED, "order not presigned");
  says: the PreSign scheme accepts an order the owner pre-signed, without ecrecover
  for:
  - evidence-2
  - justification
  - what
- id: erc1271
  source: '0x25ed72c3f671b626810a6db597dcfd50f215a423'
  file: src/mixins/Signing.sol
  line: 292
  has: EIP1271Verifier(owner).isValidSignature(orderDigest, signature) == EIP1271.MAGICVALUE
  says: the Eip1271 scheme asks the owner's code to validate the order
  for:
  - action
  - evidence-2
  - justification
  - what
- id: pull
  source: '0x25ed72c3f671b626810a6db597dcfd50f215a423'
  file: src/Settlement.sol
  line: 514
  has: proxy.claimTokens(address(t.token), t.account, address(this), t.amount);
  says: the order owner's tokens are pulled through the token approve proxy
  for:
  - what
  - whose
- id: solver
  call: '0x25ed72c3f671b626810a6db597dcfd50f215a423'
  fn: isSolver(address)(bool)
  args:
  - '0x6df7bd661daadbc9dcd7c04db50ee7dae72b6277'
  is: true
  says: a solver is enabled at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-25ed72c3, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-55, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: OKX Intent Swap settlement (verified): ECDSA orders must recover to the order''s owner, but an
    owner with code can still trade by setPreSignature or ERC-1271 and cancel with invalidateOrder. A PQ-19 migration
    notice, INFORMATIONAL (was LOW). The refuter agreed and found the recorded replay passes under EIP-8151 alone;
    no corrections.'
- who: "reader-55"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ECDSA orders must recover to order.owner (Signing.sol 128, 199-200); setPreSignature (92-96) with PreSign check (322) and Eip1271 (292) stay open to a migrated owner"
  claims: "5c4b10d4a22bfbf462b6ef4e73fd8b34e5d9ed1ae3d0e9cb406e410f3941d12e"
related: []
---

## What happens

This OKX Intent Swap settlement lets approved solvers fill users' signed swap orders. ECDSA orders must recover to the owner, so they fail once its account has real code; an EIP-7702 delegation keeps working. The owner can still pre-sign on chain or sign through ERC-1271.

## Evidence

- [recoverOrderFromTrade](https://etherscan.io/address/0x25ed72c3f671b626810a6db597dcfd50f215a423#code) requires the recovered signer to equal the order's owner.
- [setPreSignature](https://etherscan.io/address/0x25ed72c3f671b626810a6db597dcfd50f215a423#code) lets the owner approve its own order by a direct call, and an ERC-1271 scheme asks the owner's code.

## Reviewer notes

### Mechanism

settle (Settlement.sol 141-181, onlySolver) computes each trade in _processSingleTrade, which calls recoverOrderFromTrade (Signing.sol 118-133). recoverOrderSigner (145-161) picks the scheme from the trade: Eip712 and EthSign go to ecdsaRecover (177-201, ecrecover at 199); Eip1271 calls isValidSignature on the owner named in the signature (273-295); PreSign checks preSignature[orderUid] (305-323), which only the order's owner sets by calling setPreSignature (92-101). The recovered owner must equal order.owner (128). The owner's tokens are pulled through tokenApproveProxy.claimTokens (Settlement.sol 506, 514). Under EIP-8151, ecrecover returns nothing for an owner whose account has real code, so the ECDSA schemes fail with 'invalid ecdsa signature'; the PreSign and Eip1271 schemes still let that owner trade. Solvers are added and removed by the owner of the contract (126-137); the solver contract that sent the replayed transaction is a solver at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a gas amount fixed in the code: the recovery is a plain Solidity ecrecover (Signing.sol 199), which forwards the gas it needs.
- Ruled out: a signature another party holds and acts on later: each order signature is checked in the same settle call that fills it, and the owner can cancel with invalidateOrder (Settlement.sol 183-188).
- Ruled out: the replay of 0x3421aceeb041bc51e2dfcf6989e5ce06c367162a541f7d059af90e7910156ad6 is not cited: it is sent to an unverified solver contract (0x6df7bd661daadbc9dcd7c04db50ee7dae72b6277) whose own steps with the signer were not read; under EIP-8151 alone it succeeds.
- Ruled out: copies: the dossier lists none.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
