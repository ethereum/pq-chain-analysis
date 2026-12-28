---
id: archetypeerc1155-749bb51a-fixed-signer
format: 2
title: Referral mints fail if the affiliate signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, buyers lose the referral mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x749bb51a47fcf1d2566a9258801842f323c21d88'
  name: ArchetypeErc1155
  code: verified
  code_url: https://etherscan.io/address/0x06993ebfa7ca6fc9acc03322655910ed1d97bfb9#code
  proxy_of: '0x06993ebfa7ca6fc9acc03322655910ed1d97bfb9'
  copies: 1
  admin: '0xbf4afa91515d5b875227fa98bd6fdf57156466c9'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Keep the affiliate signer key a plain account or an EIP-7702 delegation; changing it needs a new drop.
evidence_level: source
checks:
- id: recover
  source: '0x06993ebfa7ca6fc9acc03322655910ed1d97bfb9'
  file: contracts/ERC1155/ArchetypeLogicErc1155.sol
  line: 424
  has: address signer = ECDSA.recover(signedMessagehash, signature);
  says: the affiliate signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x06993ebfa7ca6fc9acc03322655910ed1d97bfb9'
  file: contracts/ERC1155/ArchetypeLogicErc1155.sol
  lines:
  - 426
  - 427
  has: revert InvalidSignature();
  says: the mint reverts unless the recovered address equals the stored affiliate signer
  for:
  - evidence-1
  - justification
  - what
- id: branch
  source: '0x06993ebfa7ca6fc9acc03322655910ed1d97bfb9'
  file: contracts/ERC1155/ArchetypeLogicErc1155.sol
  lines:
  - 189
  - 195
  has: validateAffiliate(args.affiliate, signature, config.affiliateSigner);
  says: the signature is checked only when the mint names an affiliate
  for:
  - what
- id: set-once
  source: '0x06993ebfa7ca6fc9acc03322655910ed1d97bfb9'
  file: contracts/ERC1155/ArchetypeErc1155.sol
  line: 75
  has: config = config_;
  says: config, with the affiliate signer, is written in initialize
  for:
  - action
  - evidence-2
  - justification
- id: inherits
  source: '0x06993ebfa7ca6fc9acc03322655910ed1d97bfb9'
  file: contracts/ERC1155/ArchetypeErc1155.sol
  line: 25
  has: contract ArchetypeErc1155 is Initializable, ERC1155Upgradeable, OwnableUpgradeable, ERC2981Upgradeable {
  says: the implementation has no upgrade base
  for:
  - evidence-2
- id: signer
  call: '0x749bb51a47fcf1d2566a9258801842f323c21d88'
  fn: config()(string,address,uint16,uint16,uint16,uint16)
  is:
  - https://www.scatter.art/api/instareveal/e8e2vdb61ehdzp69gteja511/
  - '0x1f285dd528cf4cde3081c6d48d9df7a4f8fa9383'
  - 100
  - 0
  - 0
  - 0
  says: the affiliate signer set at this address, and an affiliate fee of 0
  for:
  - justification
  - what
- id: signer-code
  code: '0x1f285dd528cf4cde3081c6d48d9df7a4f8fa9383'
  is: empty
  says: the affiliate signer has no code at the block
  for:
  - notes
- id: owner-bal
  call: '0x749bb51a47fcf1d2566a9258801842f323c21d88'
  fn: ownerBalance()(uint128)
  is: 100000000000000
  says: the whole ETH held is the owner's mint proceeds
  for:
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x749bb51a47fcf1d2566a9258801842f323c21d88'
  is: 100000000000000
  says: the address holds 0.0001 ETH
  for:
  - whose
- id: clone
  bytecode: '0x749bb51a47fcf1d2566a9258801842f323c21d88'
  has: 363d3d373d3d3d363d7306993ebfa7ca6fc9acc03322655910ed1d97bfb95af4
  says: an EIP-1167 clone whose target is fixed in its code
  for:
  - action
- id: signer-eoa
  code: '0x1f285dd528cf4cde3081c6d48d9df7a4f8fa9383'
  is: empty
  says: the signer has no code
  for:
  - action
- id: "who-sends"
  source: "0x06993ebfa7ca6fc9acc03322655910ed1d97bfb9"
  file: "contracts/ERC1155/ArchetypeErc1155.sol"
  line: 102
  has: "mintTo(auth, quantity, _msgSender(), tokenId, affiliate, signature);"
  says: "mintToken acts for its sender: buyers send it with the signature"
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-749bb51a, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: refuted
  note: 'disagree: action: empty, though the code makes the step certain; it should say: Keep the affiliate signer
    key a plain account or EIP-7702 delegation; no function replaces it, so a new key needs a new drop. (the card
    was edited after this answer)'
- who: reader-83, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Archetype ERC-1155 drop (a clone): a mint that names an affiliate needs the affiliate signer''s
    ECDSA signature, and that signer is written only in initialize, with no setter and no upgrade. Moved to fixed-signer,
    INFORMATIONAL: only the signer moving its account to code breaks referral mints; mints without an affiliate
    keep working. The refuter objected that the action was empty; I wrote it (keep the key a plain account or a
    7702 delegation, a new drop to change it) with the refuter''s checks clone and signer-eoa.'
- who: "reader-83"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateAffiliate recovers with ECDSA and reverts unless the stored affiliate signer matches; that signer is written only in initialize, the clone has no upgrade base, and the signer has no code. INFORMATIONAL under fixed-signer fits, and the action follows from the code."
  claims: "0414b8cdf9b9548ea51cad73a27019a8d71d92242921afa4027eac5bb0fb3944"
- who: "CPerezz:census-01a28342-ConfirmB, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks hold; referral mints pay in the same call, the 0.0001 ETH held is the owner's proceeds, nothing sits behind the signature; buyers send, another key signs, so third-party holds."
  claims: "de4ed2605de7898da8dec67c16fdb8bda5fc8bf2851bda0f509c8a0ed88db16b"
related: []
---

## What happens

This ERC-1155 drop lets a buyer name an affiliate when minting, on the affiliate signer's ECDSA signature. If that signer's account takes real code, referral mints revert and buyers can't make it vouch; mints without an affiliate keep working.

## Evidence

- [validateAffiliate](https://etherscan.io/address/0x06993ebfa7ca6fc9acc03322655910ed1d97bfb9#code) recovers the signature and reverts unless it matches the stored affiliate signer.
- The [code](https://etherscan.io/address/0x06993ebfa7ca6fc9acc03322655910ed1d97bfb9#code) writes the affiliate signer only in initialize; no function changes it.

## Reviewer notes

### Mechanism

mintToken, mintTo and batchMintTo call validateAndCreditMint, which calls ArchetypeLogicErc1155.validateMint. When the affiliate argument is non-zero (lines 189-195), validateAffiliate (lines 416-429) recovers an eth_signed_message hash of the affiliate address with solady ECDSA.recover and reverts InvalidSignature unless it equals config.affiliateSigner. config is written only in initialize (ArchetypeErc1155.sol line 75), which runs once; no other function assigns affiliateSigner. The address is an EIP-1167 clone with a fixed target, and the implementation inherits only Initializable, ERC1155Upgradeable, OwnableUpgradeable and ERC2981Upgradeable (no UUPS), so neither a setter nor an upgrade replaces the key. At the block the affiliate signer 0x1f285d... is an account without code (nonce 1); the public sale list (key 0) is open (start 1752083231, end and limit at uint32 max, price 0.0001 ETH), supply 1 of 333, affiliateFee 0. Amended text: buyers need the key's signature and lose the referral mint when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: validateAffiliate uses solady ECDSA.recover only, with no isValidSignature call.
- Ruled out: a direct path for the same act: crediting a referral always needs the signature; only minting without an affiliate avoids it, so this is not the signed-shortcut issue.
- Ruled out: an upgrade: the implementation bytes contain 0x3659cfe6 and 0x4f1ef286, but its verified source has no upgradeTo (no UUPS base), so these are incidental bytes; the clone's target is fixed in its 45 bytes.
- Ruled out: a closed path: the sale list at key 0 is open at the block, so the signed path is live.
- Ruled out: who holds the affiliate signer key is not shown on chain or in source, so the action is left empty.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
