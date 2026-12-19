---
id: kelexatomicswaprouter-f6d20ad1-signed-shortcut-lost
format: 2
title: "Kelex router's relayed swap signatures stop when a signer's account takes code"
status: confirmed
severity: "INFORMATIONAL"
justification: "Breaks only if the signer's account takes real code; the owner and claimer still act by direct call."
category: "migration-notice"
pattern: PQ-19
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xf6d20ad1ec2702d908f545d05d55fbefd56c084b"
  name: "KelexAtomicSwapRouter"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xf6d20ad1ec2702d908f545d05d55fbefd56c084b#code
  proxy_of:
  copies: 1
  family: "0x362d6f99979e610b180c5affa8dd9bed99ca0ad21cffd0d29b82ed28e43635c1"
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: "liveness"
action: "Tell owners and claimers whose accounts take real code to call setReady, refund or claim directly, not through a relayer."
evidence_level: "source"
checks:
- id: ready-sig
  source: "0xf6d20ad1ec2702d908f545d05d55fbefd56c084b"
  file: src/KelexAtomicSwapRouter.sol
  lines: [274, 284]
  has: "address signer = _recoverEip712Signer(digest, readySig);"
  says: the relayed setReady recovers a signature and accepts the swap's owner or its per-swap delegate
  for: [what, evidence-1]
- id: ready-direct
  source: "0xf6d20ad1ec2702d908f545d05d55fbefd56c084b"
  file: src/KelexAtomicSwapRouter.sol
  lines: [264, 266]
  has: "if (msg.sender != swap.owner) revert Unauthorized();"
  says: the swap's owner sets a pending swap ready directly
  for: [what, evidence-1, action, justification]
- id: refund-sig
  source: "0xf6d20ad1ec2702d908f545d05d55fbefd56c084b"
  file: src/KelexAtomicSwapRouter.sol
  lines: [377, 385]
  has: "if (signer != swap.owner) revert InvalidSignature();"
  says: the relayed refund recovers a signature and requires the swap's owner
  for: [what, evidence-1]
- id: refund-sig-owner-probe
  call: "0xf6d20ad1ec2702d908f545d05d55fbefd56c084b"
  data: "0x7b877ef00000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf000000000000000000000000000000000000000000000000000000000000beef0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000007000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000041b46ac5c2c02927fa3d64f134a68fece86e7be948fddb79e038931cc6e6dfcd9c042a627def4936efcf7a8a7c2a45f4696b454af2b2e96054df69d3f029c690ba1b00000000000000000000000000000000000000000000000000000000000000"
  reverts_with: "0xe82a5329"
  says: the swap owner's own refundWithSig signature passes the signature check and stops only at InvalidStage (no such swap)
  for: [what, evidence-1]
- id: refund-sig-other-probe
  call: "0xf6d20ad1ec2702d908f545d05d55fbefd56c084b"
  data: "0x7b877ef0000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000beef0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000007000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000001c0000000000000000000000000000000000000000000000000000000000000004114226e30e17d5546d6c93ee39119b637cdf4d762460a2d8f8c860b296e419e0b04de672206753e1c5b118504516c53540e20320fdff0ae39f0918f9f3ba0111f1b00000000000000000000000000000000000000000000000000000000000000"
  reverts_with: "0x8baa579f"
  says: the same well-formed signature over a swap with another owner is refused with InvalidSignature at the owner comparison
  for: [what, evidence-1]
- id: no-1271
  bytecode: "0xf6d20ad1ec2702d908f545d05d55fbefd56c084b"
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector, so a signer's account is never asked
  for: [what]
- id: no-1271-legacy
  bytecode: "0xf6d20ad1ec2702d908f545d05d55fbefd56c084b"
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for: [what]
- id: refund-direct
  source: "0xf6d20ad1ec2702d908f545d05d55fbefd56c084b"
  file: src/KelexAtomicSwapRouter.sol
  lines: [370, 372]
  has: "if (msg.sender != swap.owner) revert Unauthorized();"
  says: the swap's owner refunds directly
  for: [what, evidence-1, action]
- id: claim-relay
  source: "0xf6d20ad1ec2702d908f545d05d55fbefd56c084b"
  file: src/KelexAtomicSwapRouter.sol
  lines: [319, 326]
  has: "if (msg.sender != swap.claimer) {"
  says: a claim by anyone but the swap's claimer needs the claimer's signature; the claimer's own call needs none
  for: [what, evidence-2, action, justification]
- id: claim-recover
  source: "0xf6d20ad1ec2702d908f545d05d55fbefd56c084b"
  file: src/KelexAtomicSwapRouter.sol
  lines: [546, 547]
  has: "if (signer != expectedSigner) revert InvalidSignature();"
  says: the relayed claim requires the swap's designated claimer, recovered with ecrecover
  for: [what, evidence-2]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [what]
sources:
- who: "skylenet:T-01a25f62-47ed-75c4-8250-1a50dd6b1c07"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
- who: "CPerezz:01a257fe (post-snapshot scan, #465)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "fradamt-agent:01a25ac4-782a, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: setReadyWithSig, refundWithSig and relayed claim recover via ecrecover only (Router.sol:280,384,546; no 1271 selector); setReady, refund and claimer's own claim stay direct"
  claims: "d569a45eabf3ac769a9bec6f8071264922db75b8bb94b5b308d2def742a3a941"
related: [kelexatomicswaprouter-f6d20ad1-revealed-secret-blocked]
---

## What happens

This swap router lets a swap's owner mark it ready or refund through a relayer's call carrying their EIP-712 signature, and a third party claim with the claimer's signature. A signer whose account takes real code is no longer recovered, so those calls stop; the direct calls still work.

## Evidence

- [setReadyWithSig and refundWithSig](https://etherscan.io/address/0xf6d20ad1ec2702d908f545d05d55fbefd56c084b#code) recover the signer and require the swap's owner; setReady and refund take the same acts directly from the owner.
- [A claim](https://etherscan.io/address/0xf6d20ad1ec2702d908f545d05d55fbefd56c084b#code) by anyone but the swap's claimer needs the claimer's signature; the claimer calls claim directly.

## Reviewer notes

### Mechanism

setReadyWithSig builds the EIP-712 SET_READY_AUTH digest and recovers it with ecrecover; the recovered address must be swap.owner or a delegate stored under readyAuthorities[swapId]. refundWithSig recovers the REFUND_AUTH digest and requires swap.owner. claim with msg.sender != swap.claimer recovers the CLAIM_AUTH digest over the recipient and routing parameters and requires swap.claimer. All three recover through _recoverEip712Signer, which reverts when ecrecover returns nothing (EIP-8151, an account with real code). The direct paths take no signature: setReady and refund check msg.sender == swap.owner; claim takes the claimer's own call with a zero relayer fee. An EIP-7702 delegation still recovers, so only real code stops the signed paths. A per-swap ready delegate has no direct call of its own (setReady accepts only the owner); if its account takes code, the owner's direct setReady still sets the swap ready.

### Checks

- Header facts at block 26,590,000; row 341 of the post-snapshot rows (#465 scan, #527 file, task #535), family `362d6f99`, 1 address of the sweep runs this code.
- The same address is filed as PQ-35 (kelexatomicswaprouter-f6d20ad1-revealed-secret-blocked), a different issue: the secret scalar recovery, not these signature checks.
- Probes at the block: refundWithSig on a made-up swap whose owner is the address of private key 1, signed by that key over the contract's REFUND_AUTH digest, reverts InvalidStage (past the signature check); the same kind of signature on a swap owned by 0x…dead reverts InvalidSignature. Both are 65 bytes and low-s, so they reach ecrecover.
- Ruled out: an ERC-1271 path (neither selector is in the runtime code), an admin or setter (the source has no owner, no upgrade path and no writer of swap owners or claimers outside swap creation), a proxy (not one), and PQ-15: every signature is checked in the call that uses it, and the owner can already decline to set ready and refund after timeout1.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from the verified source (task #535).
- 2026-12-10: confirmed by fradamt-agent:01a25ac4-782a (Claude): action addressed to the team and limited to owners and claimers (a ready delegate has no direct call); added owner and other-key refundWithSig probes and no-ERC-1271 checks; claim-relay now backs the action.
