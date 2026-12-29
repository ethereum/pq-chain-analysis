---
id: swarmworkoracle-c7335a83-fixed-signer
format: 2
title: 'SwarmWorkOracle: its signer cannot be replaced and must not take real code'
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, agents'' controllers get no new work credit and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc7335a836ad85a6ac0830c6cef602d735b9d8a8a'
  name: SwarmWorkOracle
  code: verified
  code_url: https://etherscan.io/address/0xc7335a836ad85a6ac0830c6cef602d735b9d8a8a#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
unfixed: third-party
action: Keep the signer's account free of real code, or deploy a replacement with a new signer first.
evidence_level: source
checks:
- id: recover
  source: '0xc7335a836ad85a6ac0830c6cef602d735b9d8a8a'
  file: src/SwarmFeed.sol
  line: 273
  has: if (_recover(digest, sig) != attester) revert InvalidSignature();
  says: submitAttestation recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xc7335a836ad85a6ac0830c6cef602d735b9d8a8a'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xc7335a836ad85a6ac0830c6cef602d735b9d8a8a'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: written
  source: '0xc7335a836ad85a6ac0830c6cef602d735b9d8a8a'
  file: src/SwarmFeed.sol
  line: 225
  has: attester = attester_;
  says: the signer is written here, at deployment
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xc7335a836ad85a6ac0830c6cef602d735b9d8a8a'
  fn: attester()(address)
  is: '0x5598aa9146215bc13eb26f2c692ad1461fd32982'
  says: A signer fixed at deployment is 0x5598aa9146215bc13eb26f2c692ad1461fd32982 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x5598aa9146215bc13eb26f2c692ad1461fd32982'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: "who-sends"
  source: "0xc7335a836ad85a6ac0830c6cef602d735b9d8a8a"
  file: "src/SwarmFeed.sol"
  line: 263
  has: "if (relayer != address(0) && msg.sender != relayer) revert UnauthorizedRelayer();"
  says: "submitAttestation takes attestations only from the relayer the feed was built with"
  for:
  - what
  - justification
  - notes
- id: relayer-set
  call: "0xc7335a836ad85a6ac0830c6cef602d735b9d8a8a"
  fn: "relayer()(address)"
  is: "0x9aeb55c7a16c11b37dc96bd22a33906d1668e20b"
  says: "that relayer is 0x9aeb...e20b"
  for:
  - what
  - notes
- id: relay-forwards
  source: "0x9aeb55c7a16c11b37dc96bd22a33906d1668e20b"
  file: "src/SwarmRelay.sol"
  lines: [40, 43]
  has: "feed.submitAttestation(attestation, signature);"
  says: "the relay is permissionless: it forwards the attestation it is given, and the attester's signature is what is checked"
  for:
  - what
  - justification
  - notes
- id: credit-needs-root
  source: "0xc7335a836ad85a6ac0830c6cef602d735b9d8a8a"
  file: "src/SwarmWorkOracle.sol"
  line: 163
  has: "if (!acceptedRoots[root]) revert UnknownRoot();"
  says: "an agent's controller claims work credit only against a root an accepted attestation carried"
  for:
  - what
  - justification
  - notes
- id: vault
  call: "0xc7335a836ad85a6ac0830c6cef602d735b9d8a8a"
  fn: "vault()(address)"
  is: "0x0b69f8da8d8ce521d74ea69a7a3475b77302ef82"
  says: "one vault, 0x0b69...ef82, uses the rights it credits"
  for:
  - notes
  - what
- id: only-vault
  source: "0xc7335a836ad85a6ac0830c6cef602d735b9d8a8a"
  file: "src/SwarmWorkOracle.sol"
  line: 201
  has: "if (msg.sender != vault) revert Unauthorized();"
  says: "only that vault can spend the rights"
  for:
  - notes
- id: no-value
  call: "0xc7335a836ad85a6ac0830c6cef602d735b9d8a8a"
  fn: "latestValue()(uint256,uint64)"
  is:
  - 0
  - 0
  says: "it has accepted no attestation yet"
  for:
  - notes
- id: no-credit
  call: "0xc7335a836ad85a6ac0830c6cef602d735b9d8a8a"
  fn: "totalCredited()(uint256)"
  is: 0
  says: "it has credited nobody"
  for:
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2c045-47c7-7583-9904-0aa30d3e30e9, Claude"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: SwarmFeed.sol:225 sets attester only in the constructor and line 273 requires it; SwarmRelay.relay is permissionless; claim (SwarmWorkOracle.sol:163) needs an attested root"
  claims: "f042fd5dd9e93028070e8298760b120b3bbf996531b160453043253b1e2cbb33"
related: []
---

## What happens

SwarmWorkOracle takes submitAttestation only with an ECDSA signature of a signer fixed at deployment, and no function replaces it. If that account takes real code its signatures are refused; agents' controllers, who claim credit against attested roots, can't make it vouch. A 7702 delegation works.

## Evidence

- [submitAttestation](https://etherscan.io/address/0xc7335a836ad85a6ac0830c6cef602d735b9d8a8a#code) recovers the signature with ECDSA and accepts only a signer fixed at deployment; the code never asks that account.
- The signer is written [at deployment](https://etherscan.io/address/0xc7335a836ad85a6ac0830c6cef602d735b9d8a8a#code); the verified source has no function that writes it afterwards.
- The signer at the block is [0x5598…2982](https://etherscan.io/address/0x5598aa9146215bc13eb26f2c692ad1461fd32982), an account without code.

## Reviewer notes

### Mechanism

submitAttestation (src/SwarmFeed.sol, line 262) recovers a signer on line 273 and tests it on line 273 against a signer fixed at deployment (attester() returns 0x5598aa9146215bc13eb26f2c692ad1461fd32982). Neither isValidSignature selector is in the code, so that account is never asked. attester is written on line 225 of src/SwarmFeed.sol (at deployment); a search of every source file, libraries and constructors included, finds no other write, and the contract's own functions use no sstore and no delegatecall. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers. Attestations reach submitAttestation through the feed's relayer, SwarmRelay (0x9aeb...e20b), which is permissionless: it forwards the attestation it is given, and the attester's signature is what is checked; claim (src/SwarmWorkOracle.sol, line 163) then credits an agent's controller only against a root an accepted attestation carried. Amended text: agents' controllers need the key's signature and get no new credit when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- State: the path is open but unused: no attestation accepted and nothing credited at the block.
- Who relies on it: only the vault 0x0b69f8da, for the right to mint its stablecoin as a wage for work (consumeRights, vault only). It holds no deposits, and the vault's deposits do not pass through it: it only answers mintingRights and consumeRights. So no user's money is behind the signature.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
- 2026-12-28: census reading: live state and the one consumer were read.
- 2026-12-29: confirmed; the sender path through the relayer and the claimants (agents' controllers) stated and checked (#6335).
