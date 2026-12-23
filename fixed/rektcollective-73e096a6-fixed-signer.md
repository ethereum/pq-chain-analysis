---
id: rektcollective-73e096a6-fixed-signer
format: 2
title: REKT Collective team mints stop if their fixed signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: The team-mint signer is fixed for good. If its account takes real code that ignores ERC-1271, team
  mints stop.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x73e096a6cecf53692386e7747c0fba5f2773079d'
  name: RektCollective
  code: verified
  code_url: https://etherscan.io/address/0x73e096a6cecf53692386e7747c0fba5f2773079d#code
  copies: 1
  upgradeable: 'no'
  admin: '0x9c5e6199a4734188ced0d52ef8d47e7bfacd9a77'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 20
impact: liveness
action: Keep the team-mint signer's account free of real code, or give that code an ERC-1271 isValidSignature that
  approves its signatures.
evidence_level: source
checks:
- id: free-signer-decl
  source: '0x73e096a6cecf53692386e7747c0fba5f2773079d'
  file: contracts/RektCollective.sol
  line: 21
  has: address FREE_MINT_SIGNER = 0xCB585beeDb64a84dd22B60A4Fb5b33d6fa9B1274;
  says: the team-mint signer is written at deployment; no function writes it again
  for:
  - action
  - evidence-1
  - justification
  - what
- id: verify-free
  source: '0x73e096a6cecf53692386e7747c0fba5f2773079d'
  file: contracts/RektCollective.sol
  line: 127
  has: return SignatureChecker.isValidSignatureNow(FREE_MINT_SIGNER, digest, signature);
  says: team mint signatures are checked with SignatureChecker against FREE_MINT_SIGNER
  for:
  - evidence-1
  - justification
  - what
- id: teammint
  source: '0x73e096a6cecf53692386e7747c0fba5f2773079d'
  file: contracts/RektCollective.sol
  lines:
  - 60
  - 65
  has: 'require(_verify(_hash(msg.sender, _nftIndex, _quantity), _signature, false), "NFT: Invalid Claiming!");'
  says: TeamMint checks the claim bitmask and the free-mint signature, then mints, with no supply check
  for:
  - evidence-1
  - what
- id: supply-check
  source: '0x73e096a6cecf53692386e7747c0fba5f2773079d'
  file: contracts/RektCollective.sol
  line: 43
  has: require(totalSupply() < MAX_SUPPLY, "Sold out, mfers");
  says: only mint checks the supply cap
  for:
  - what
- id: try-ecdsa
  source: '0x73e096a6cecf53692386e7747c0fba5f2773079d'
  file: '@openzeppelin/contracts/utils/cryptography/SignatureChecker.sol'
  lines:
  - 30
  - 31
  has: if (error == ECDSA.RecoverError.NoError && recovered == signer) {
  says: ECDSA is tried first and accepted when it returns the signer
  for:
  - evidence-2
  - justification
  - what
- id: erc1271-call
  source: '0x73e096a6cecf53692386e7747c0fba5f2773079d'
  file: '@openzeppelin/contracts/utils/cryptography/SignatureChecker.sol'
  lines:
  - 35
  - 36
  has: abi.encodeWithSelector(IERC1271.isValidSignature.selector, hash, signature)
  says: otherwise the signer itself is asked through ERC-1271
  for:
  - action
  - evidence-2
  - justification
  - what
- id: erc1271-result
  source: '0x73e096a6cecf53692386e7747c0fba5f2773079d'
  file: '@openzeppelin/contracts/utils/cryptography/SignatureChecker.sol'
  line: 38
  has: return (success && result.length == 32 && abi.decode(result, (bytes4)) == IERC1271.isValidSignature.selector);
  says: the signature counts on that branch only when the signer's code returns the ERC-1271 magic value
  for:
  - action
  - evidence-2
  - justification
  - what
- id: oz-version
  source: '0x73e096a6cecf53692386e7747c0fba5f2773079d'
  file: '@openzeppelin/contracts/utils/cryptography/SignatureChecker.sol'
  line: 2
  has: last updated v4.5.0
  says: the library is OpenZeppelin v4.5.0, which tries ECDSA before ERC-1271
  for:
  - notes
- id: ecrecover
  source: '0x73e096a6cecf53692386e7747c0fba5f2773079d'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 169
  - 171
  has: return (address(0), RecoverError.InvalidSignature);
  says: an empty recovery is reported as an error, so only the ERC-1271 branch can accept
  for:
  - what
- id: wl-signer
  storage: '0x73e096a6cecf53692386e7747c0fba5f2773079d'
  slot: '0x9'
  is: '0x000000000000000000000000e86cc8e0fd53b912dac2ad68986cee3e3a7b8d02'
  says: WHITELIST_SIGNER is stored in slot 9
  for:
  - notes
- id: free-signer
  storage: '0x73e096a6cecf53692386e7747c0fba5f2773079d'
  slot: '0xa'
  is: '0x000000000000000000000000cb585beedb64a84dd22b60a4fb5b33d6fa9b1274'
  says: FREE_MINT_SIGNER is stored in slot 10, unchanged since deployment
  for:
  - evidence-1
  - evidence-3
- id: free-signer-code
  code: '0xcb585beedb64a84dd22b60a4fb5b33d6fa9b1274'
  is: empty
  says: 'the team-mint signer has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
- id: sold-out
  call: '0x73e096a6cecf53692386e7747c0fba5f2773079d'
  fn: totalSupply()(uint256)
  is: '1111'
  says: 1,111 tokens exist
  for:
  - what
- id: max-supply
  call: '0x73e096a6cecf53692386e7747c0fba5f2773079d'
  fn: MAX_SUPPLY()(uint256)
  is: '1111'
  says: the cap is 1,111, so mint reverts
  for:
  - what
- id: rekt-mode
  call: '0x73e096a6cecf53692386e7747c0fba5f2773079d'
  fn: REKTMode()(bool)
  is: 'true'
  says: the whitelist branch of mint is switched off at the block
  for:
  - notes
- id: owner
  call: '0x73e096a6cecf53692386e7747c0fba5f2773079d'
  fn: owner()(address)
  is: '0x9c5e6199a4734188ced0d52ef8d47e7bfacd9a77'
  says: the owner is a separate address from both signers
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r76-73e096a6, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-76, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: LOW to INFORMATIONAL and moved to fixed-signer (PQ-17): RektCollective TeamMint (no supply check,
    live) uses OZ SignatureChecker 4.5 (ECDSA first) with a signer that has no setter. First author''s not-affected
    redone; refuter agrees.'
- who: "reader-76"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: OZ SignatureChecker 4.5 ECDSA first; signer with no setter; state stated: sold out but TeamMint uncapped and live"
  claims: "5fcb1f4cea4b474082a4af8d37356a609cc621bbd218ae5038853d7d9348a818"
related: []
---

## What happens

REKT Collective's sale is sold out (1,111), but TeamMint has no cap and still mints on a signature from a signer fixed at deployment. It tries ECDSA first, then asks the signer by ERC-1271. If that signer takes real code that does not answer, team mints stop. EIP-7702 delegations keep working.

## Evidence

- [TeamMint](https://etherscan.io/address/0x73e096a6cecf53692386e7747c0fba5f2773079d#code) checks a signature from a signer written at deployment, with no supply check; no function changes that signer.
- The [signature check](https://etherscan.io/address/0x73e096a6cecf53692386e7747c0fba5f2773079d#code) tries ECDSA first and asks the signer through ERC-1271 only when ECDSA does not return it.
- The team-mint signer is [0xcb58…1274](https://etherscan.io/address/0xcb585beedb64a84dd22b60a4fb5b33d6fa9b1274), an account without code.

## Reviewer notes

### Mechanism

TeamMint (RektCollective.sol, lines 60-65) requires _verify(..., false), which calls SignatureChecker.isValidSignatureNow with FREE_MINT_SIGNER (line 127). The library is OpenZeppelin v4.5.0 (SignatureChecker.sol line 2): it runs ECDSA.tryRecover and accepts when the recovered address is the signer (lines 30-31), else staticcalls isValidSignature on the signer with the full signature (lines 35-38). Under EIP-8151 ecrecover returns nothing for an account with real code; tryRecover reports an error (ECDSA.sol 169-171), so only the ERC-1271 branch can accept. FREE_MINT_SIGNER and WHITELIST_SIGNER are state variables set in their declarations (lines 20-21, slots 10 and 9); no function in RektCollective or its bases writes them, and the contract is not upgradeable. TeamMint checks only the per-index claim bitmask, not MAX_SUPPLY (lines 60-65), and _mint in ERC721A has no cap.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: the whitelist path: mint requires totalSupply below MAX_SUPPLY (line 43); totalSupply is 1,111 and MAX_SUPPLY is 1,111, MAX_SUPPLY has no setter and the contract exposes no burn, so supply never falls; the whitelist signer 0xe86cc8e0fd53b912dac2ad68986cee3e3a7b8d02 (slot 9) can no longer be used. REKTMode is true at the block.
- Ruled out: not-affected because of an ERC-1271 fallback: OpenZeppelin v4.5.0 asks ERC-1271 only after ECDSA fails, so a signer whose new real code does not answer ERC-1271 loses the path; EIP-8151 changes the ECDSA branch for it.
- Ruled out: the earlier note said the trusted key is the owner: the owner 0x9c5e6199a4734188ced0d52ef8d47e7bfacd9a77 (slot 8) signs nothing here and cannot replace either signer; owner-only functions set the base URI, toggle REKTMode and withdraw ETH.
- Ruled out: a fixed gas amount: the ERC-1271 staticcall and the recovery forward all gas.
- Ruled out: copies and proxies: the dossier lists no copies, no dependents and no proxy pointing here; the address is used directly.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
