---
id: contract-0bf91904-fixed-signer
format: 2
title: NFTs2Me collection's fixed protocol-fee signer cannot be replaced
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, creators lose the fee waiver and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x0bf919049bd14770c9a736d7f857def42ceb2768"
  name: "N2MERC721A"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x0000000000a248a99f797ec03160a76b18415074#code
  proxy_of: "0x0000000000a248a99f797ec03160a76b18415074"
  copies: 14
  family: "0x3db35e330b535f6c8fb23dd63d94eca84311b73d0e581b37a4a9fc613b63f316"
  upgradeable: "no"
  admin: "0x355b9dec547120c89ee98690c3bc981d85f1aaf0"
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
unfixed: third-party
action: Keep the N2M_SIGNER account free of real code; the signer is a constant with no setter, so another signer needs a new deployment.
evidence_level: source
checks:
- id: cloneaddr
  bytecode: "0x0bf919049bd14770c9a736d7f857def42ceb2768"
  has: "0000000000a248a99f797ec03160a76b18415074"
  says: the minimal proxy's embedded target is the N2MERC721A implementation
  for:
  - notes
  - name
  - proxy_of
  - upgradeable
- id: clonecode
  code: "0x0bf919049bd14770c9a736d7f857def42ceb2768"
  is: contract
  bytes: 44
  says: a 44-byte minimal-proxy clone, not an EIP-7702 delegation
  for:
  - notes
- id: signer-decl
  source: "0x0000000000a248a99f797ec03160a76b18415074"
  file: contracts/Storage.sol
  line: 99
  has: address internal constant N2M_SIGNER = 0x00000000156D54b85de04c897356026a5ff2cBc9;
  says: the trusted signer is a constant baked into the shared implementation, with no setter
  for:
  - action
  - evidence-2
  - justification
  - what
- id: recover
  source: "0x0000000000a248a99f797ec03160a76b18415074"
  file: contracts/Common.sol
  lines: [296, 312]
  has: if (signer != N2M_SIGNER) _revert(SignatureMismatch.selector);
  says: removeProtocolFee recovers a signature by plain ECDSA and reverts unless it recovers N2M_SIGNER exactly
  for:
  - evidence-1
  - justification
  - what
- id: signer-code
  code: "0x00000000156d54b85de04c897356026a5ff2cbc9"
  is: empty
  says: the signer is a plain address
  for:
  - justification
  - what
- id: signer-nonce
  nonce: "0x00000000156d54b85de04c897356026a5ff2cbc9"
  is: 0
  says: the signer has never sent a transaction
  for:
  - notes
- id: wrongsigner-reverts
  call: "0x0bf919049bd14770c9a736d7f857def42ceb2768"
  data: "0x28d5be32000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000bf919049bd14770c9a736d7f857def42ceb27680000000000000000000000000000000000000000000000000000000000000001c788cfc3abaed72a9e0aceeeef9ed469bb16575d5609345eb922bfbc93a246dc68bd30079b57a1b153096933e2f5bcd68800bbe3fb621b92fd348963fe44eccd1b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  reverts: true
  says: a well-formed signature from any other key reverts
  for:
  - evidence-1
  - what
- id: fee
  call: "0x0bf919049bd14770c9a736d7f857def42ceb2768"
  fn: protocolFee()(uint256)
  is: "500000000000000"
  says: the collection still pays the protocol fee this function would remove
  for:
  - what
  - whose
  - evidence-3
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
- id: "who-sends"
  source: "0x0000000000a248a99f797ec03160a76b18415074"
  file: "contracts/Common.sol"
  line: 296
  has: "function removeProtocolFee(bytes calldata signature, uint256 fee, address feeReceiver) external payable override {"
  says: "removeProtocolFee doesn't limit who sends it: any account can bring the signature"
  for:
  - what
  - justification
  - notes
sources:
- who: "CPerezz:01a257f1"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
  rating: INFORMATIONAL
  pattern: PQ-17
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: removeProtocolFee recovers by Solady ECDSA and reverts unless it equals constant N2M_SIGNER (Storage.sol 99); a wrong signer reverts on chain; only the fee removal is affected."
  claims: "ad87f458a03bf225341d19a8a5952c64dda39d632f709c13d28b322b287b0253"
- who: "parithosh:01a257ba-645f, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every fact and check re-read at the block holds; code now names the backed proxy_of 0x00000000, verified on Sourcify or Blockscout (#1114)"
  claims: "9c5a7080271de4a87a7cbd715012d409abf489a16939fbc880f5663de182fac2"
- who: "skylenet:T-01a2bc68-3b36-7624-afa5-d343a0a58ce7, DeepSeek"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: clone runs N2MERC721A; removeProtocolFee recovers plain ECDSA and requires constant N2M_SIGNER (Storage.sol:99, Common.sol:296-312), no setter or ERC-1271; signer no code; creators lose, unfixed third-party"
  claims: "b9616cd0ba07c369c908c7ac9aface316fcd9d92871449a55774b1174af7a127"
related: []
---

## What happens

This NFTs2Me collection lets the creator remove the protocol fee only with a signature from a fixed NFTs2Me signer, checked by plain ECDSA with no ERC-1271 fallback. If that signer migrates to real code, removeProtocolFee fails for good; nothing else is affected. Creators cannot make it vouch.

## Evidence

- [removeProtocolFee](https://sourcify.dev/server/repo-ui/1/0x0000000000a248a99f797ec03160a76b18415074) recovers a signature by plain ECDSA and reverts unless it recovers the constant N2M_SIGNER exactly.
- [N2M_SIGNER](https://sourcify.dev/server/repo-ui/1/0x0000000000a248a99f797ec03160a76b18415074) is a constant baked into the shared implementation code, with no setter anywhere.
- The collection still [pays](https://etherscan.io/address/0x0bf919049bd14770c9a736d7f857def42ceb2768) the 0.0005 ETH protocol fee this function would remove.

## Reviewer notes

### Mechanism

The address is a 44-byte minimal-proxy clone whose embedded target is N2MERC721A 0x0000000000a248a99f797ec03160a76b18415074 (the "NFTs2Me" collection-generator implementation, shared by every collection of this family and, beyond it, by every NFTs2Me collection deployed from the same generator). removeProtocolFee (Common.sol, lines 296-324) builds a digest over its own selector, the requested fee, the fee receiver, this clone's address and the chain id, recovers its signer with Solady's plain ECDSA.recoverCalldata (which calls only the ecrecover precompile, with no ERC-1271 branch), and reverts SignatureMismatch (line 312) unless the recovered address equals N2M_SIGNER, a constant declared in Storage.sol (line 99) with no write anywhere in the source. N2M_SIGNER (0x00000000156D54b85de04c897356026a5ff2cBc9) has no code and has never sent a transaction. The clone's own implementation target is itself immutable (baked into the clone's 44-byte bytecode), so there is no way, by upgrade or otherwise, to point this address at different logic with a different signer. Amended text: creators need the key's signature and lose the fee waiver when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,590,000; the family counts 14 clones of this code; no account of this family holds value, so the first row was taken (per the brief).
- Ruled out: a lost signed shortcut (PQ-19): removeProtocolFee has no direct-call equivalent; nothing else in the source ever sets _feesRemoved or writes N2M_SIGNER.
- Ruled out: an ERC-1271 route: Solady's ECDSA.recoverCalldata used here calls only the ecrecover precompile (address 1); it never asks the recovered address through ERC-1271.
- Ruled out: a break with nobody migrating: recovery gets no fixed gas.
- Ruled out: funds locked: the only effect of a failed removeProtocolFee is that the collection keeps paying the protocol fee on future mints; nothing is held in escrow by this function, and the collection's own owner-only functions use a separate check (msg.sender-based), unaffected.

### History

- 2026-12-09: filed as the parent of a post-snapshot family, from the verified source and reads at block 26,590,000.
- 2026-12-10: code names the implementation the backed proxy_of runs, #1114.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
