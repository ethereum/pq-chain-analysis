---
id: contract-543bc68d-signed-release-ecdsa-only
format: 2
title: An order escrow releases a seller's deposit on an ECDSA signature alone
status: confirmed
severity: MEDIUM
justification: A forged seller signature pays an open order to its buyer; a new deployment users move to is the fix.
category: quantum-exposure
pattern: PQ-1
study:
as_of: 2026-12-27
block: 26721100
contract:
  address: "0x543bc68d256d7123e78c2f3dd749064b1c4a7947"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x543bc68d256d7123e78c2f3dd749064b1c4a7947#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Deploy a version whose signed actions accept ERC-1271 or a post-quantum scheme, and move users to it.
evidence_level: bytecode
checks:
- id: personal-sign
  bytecode: "0x543bc68d256d7123e78c2f3dd749064b1c4a7947"
  has: "19457468657265756d205369676e6564204d6573736167653a0a3332"
  says: the code hashes what it checks as an Ethereum signed message, the form a key's ECDSA signature takes
  for: [what, evidence-1]
- id: no-erc1271
  bytecode: "0x543bc68d256d7123e78c2f3dd749064b1c4a7947"
  has: "1626ba7e"
  absent: true
  says: the code never calls ERC-1271 isValidSignature, so a signer's account code is never asked
  for: [what, evidence-1, justification, action]
- id: test-release-seller
  call: "0x543bc68d256d7123e78c2f3dd749064b1c4a7947"
  data: "0x9198a77700000000000000000000000019e7e376e7c213b7e7e7e46cc70a5dd086daff2a00000000000000000000000000000000000000000000000000000000000000aa0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006b30e718000000000000000000000000000000000000000000000000000000006b30eb0000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000041c2ad8be85d9561b563cb035a89aec1d2d0625207649d61beeb83791af3758c167ec67cb7206edd649e7479b4e6f86552f5d5ead8d70d3e6deb7a5db9594b8a821c00000000000000000000000000000000000000000000000000000000000000"
  from: "0x90f79bf6eb2c4f870365e785982e1f101e93b906"
  is: "0x"
  override:
    '0x543bc68d256d7123e78c2f3dd749064b1c4a7947':
      stateDiff:
        '0x3cd4a3e71e0382cca8186dd6c96fe4978aa57b2a578a3e3138ae1a0e4b7b3c6c': '0x00000001000000006b30f2d0c02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
        '0x3cd4a3e71e0382cca8186dd6c96fe4978aa57b2a578a3e3138ae1a0e4b7b3c6d': '0x0000000000000000000000003c44cdddb6a900fa2b585dd299e03d12fa4293bc'
        '0x3cd4a3e71e0382cca8186dd6c96fe4978aa57b2a578a3e3138ae1a0e4b7b3c6e': '0x00000000000000000000000090f79bf6eb2c4f870365e785982e1f101e93b906'
        '0x3cd4a3e71e0382cca8186dd6c96fe4978aa57b2a578a3e3138ae1a0e4b7b3c70': '0x000000000000000000000000000000000000000000000000016345785d8a0000'
    '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2':
      stateDiff:
        '0xee7d0124ef09162c8f06dfc0899ae04e61ad282d7df516c1ea0d702c5d12cc68': '0x000000000000000000000000000000000000000000000000016345785d8a0000'
  says: with a staged open order of 0.1 WETH, a release signed by a test seller key and sent by a third party goes through
  for: [what, evidence-2, justification, notes]
- id: test-release-other
  call: "0x543bc68d256d7123e78c2f3dd749064b1c4a7947"
  data: "0x9198a77700000000000000000000000019e7e376e7c213b7e7e7e46cc70a5dd086daff2a00000000000000000000000000000000000000000000000000000000000000aa0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006b30e718000000000000000000000000000000000000000000000000000000006b30eb0000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000041bb1c750f60491ed99ef8ae96b1d1590d30d4819763ea31ce4b5d717667c8232f1396ca1b12b069e8841d12762d4ad0ded4b48b1d0fa6fdc58fb1a71105d4b4a51c00000000000000000000000000000000000000000000000000000000000000"
  from: "0x90f79bf6eb2c4f870365e785982e1f101e93b906"
  reverts_with: "0x3d693ada"
  override:
    '0x543bc68d256d7123e78c2f3dd749064b1c4a7947':
      stateDiff:
        '0x3cd4a3e71e0382cca8186dd6c96fe4978aa57b2a578a3e3138ae1a0e4b7b3c6c': '0x00000001000000006b30f2d0c02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
        '0x3cd4a3e71e0382cca8186dd6c96fe4978aa57b2a578a3e3138ae1a0e4b7b3c6d': '0x0000000000000000000000003c44cdddb6a900fa2b585dd299e03d12fa4293bc'
        '0x3cd4a3e71e0382cca8186dd6c96fe4978aa57b2a578a3e3138ae1a0e4b7b3c6e': '0x00000000000000000000000090f79bf6eb2c4f870365e785982e1f101e93b906'
        '0x3cd4a3e71e0382cca8186dd6c96fe4978aa57b2a578a3e3138ae1a0e4b7b3c70': '0x000000000000000000000000000000000000000000000000016345785d8a0000'
    '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2':
      stateDiff:
        '0xee7d0124ef09162c8f06dfc0899ae04e61ad282d7df516c1ea0d702c5d12cc68': '0x000000000000000000000000000000000000000000000000016345785d8a0000'
  says: the same release signed by another key (the buyer's) is refused with NotAllowed, so the signer must be the seller
  for: [what, evidence-2, notes]
- id: no-order-today
  call: "0x543bc68d256d7123e78c2f3dd749064b1c4a7947"
  data: "0x9198a77700000000000000000000000019e7e376e7c213b7e7e7e46cc70a5dd086daff2a00000000000000000000000000000000000000000000000000000000000000aa0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006b30e718000000000000000000000000000000000000000000000000000000006b30eb0000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000041c2ad8be85d9561b563cb035a89aec1d2d0625207649d61beeb83791af3758c167ec67cb7206edd649e7479b4e6f86552f5d5ead8d70d3e6deb7a5db9594b8a821c00000000000000000000000000000000000000000000000000000000000000"
  from: "0x90f79bf6eb2c4f870365e785982e1f101e93b906"
  reverts_with: "0xe37d4aeb"
  says: without the staged order the same release stops at WrongState, so no such order is open at the block
  for: [notes]
- id: release-direct
  selector: "0x543bc68d256d7123e78c2f3dd749064b1c4a7947"
  fn: release(address,bytes32)
  says: a seller can also release by a direct call
  for: [notes]
- id: revoke
  selector: "0x543bc68d256d7123e78c2f3dd749064b1c4a7947"
  fn: revokeSignatures()
  says: a signer can void its outstanding signatures by a direct call
  for: [notes]
- id: no-proxy
  storage: "0x543bc68d256d7123e78c2f3dd749064b1c4a7947"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: 0
  says: the EIP-1967 implementation slot is empty
  for: [evidence-3, justification]
- id: no-upgrade
  selector: "0x543bc68d256d7123e78c2f3dd749064b1c4a7947"
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for: [evidence-3, justification]
sources:
- who: "skylenet:T-01a2b680-1cef-71e0-8d24-106a5ae8e224, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:helper-01a2b9b9, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: test-release-seller/no-erc1271: a forged seller signature alone pays an open order to its buyer; no-proxy/no-upgrade show only a new deployment fixes it."
  claims: "5c45ceaf1f75c9c4588532e9bf99f460f292330ada69761cb73ca2cde8c0bae6"
related: []
---

## What happens

This escrow holds a seller's tokens for a named buyer and pays them out on release. Anyone may submit a release the
seller signed, and it checks that signature with ECDSA only. A quantum attacker with the seller's key, such as a buyer
who never paid, could sign one and take the deposit.

## Evidence

- The [code](https://etherscan.io/address/0x543bc68d256d7123e78c2f3dd749064b1c4a7947#code) checks signed actions as Ethereum signed messages and never asks a signer's account (no ERC-1271).
- With a staged open order, a release signed by the seller's key goes through from a third party; signed by another key, it
  is refused ([contract](https://etherscan.io/address/0x543bc68d256d7123e78c2f3dd749064b1c4a7947#code)).
- No proxy and no upgrade function in the [contract](https://etherscan.io/address/0x543bc68d256d7123e78c2f3dd749064b1c4a7947#code).

## Reviewer notes

### Mechanism

A seller opens an order with `14f6d887` (id, token, buyer, amount, fee, fee recipient, arbiter, expiry), keyed by
`keyOf(seller, id)`, and the code pulls the tokens in. The buyer marks it paid; the seller releases to the buyer or
disputes; the named arbiter resolves a dispute; the buyer cancels, or the order expires, back to the seller. Each act
has a signed twin that anyone may send: release `9198a777` (seller's key), mark paid `805801f7` and cancel `c3618aed`
(buyer's key), dispute `a10db764`. Each hashes (chain id, contract, an action tag, seller, id, the signer's nonce,
valid-from, deadline, at most 86,400 seconds apart) as a personal message and recovers it at `0x01`. A forged seller
release pays the escrow to the order's buyer, even before the buyer marks it paid; a forged buyer cancel refunds the
seller after the buyer has paid off chain.

### Checks

- Block 26,721,100: 10,215 bytes, no verified source, no proxy slot, storage slots 0 to 5 empty, no owner or admin
  selector; it holds nothing and no order is open. Created at block 26,719,240 through the deterministic deployer; no
  transaction has called it.
- On a fork of that block an order opened with 0.1 WETH; the seller-signed release paid it to the buyer; each signed act
  refused a signature from the other party; after `revokeSignatures()` a release signed under the old nonce reverted
  with SignatureRevoked.
- Not PQ-15: every signature is checked in the call that uses it, and a signer can void it without migrating. The
  EIP-8151 side is PQ-19 (each signed act has a direct twin), which the amended text covers.

### History

- 2026-12-27: scaffolded by tools/new_finding.py at block 26721100; filed HIGH (exposure rubric: a user's funds stay
  forgeable after the user migrates, in a contract nobody can change).
- 2026-12-28: settled MEDIUM. The HIGH clause is for pooled funds whose fix needs many independent parties, or a
  user's own funds that stay forgeable after that user's own account migrates; neither holds here. Each order is one
  seller and one buyer, not a shared pool, closes within at most a day (`valid-from`/`deadline`), and the seller can
  always act by a direct call or `revokeSignatures()` instead of the signed path. The only fix is a new deployment
  that accepts ERC-1271 or a post-quantum scheme, which users move to for new orders: AGENTS.md's MEDIUM clause.
  `contract.project` stays unestablished (no verified source, no caller yet): that does not block confirming a card.
