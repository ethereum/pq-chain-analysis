---
id: sponsoredcctpsrcperiphery-6769155b-rotate-signer-before-migrating
format: 2
title: Sponsored CCTP deposits stop if the quote signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: This check breaks only if the quote signer's account takes real code, and the owner can replace the
  key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6769155b16f25d317819efef011e0a50a48e83c5'
  name: SponsoredCCTPSrcPeriphery
  project: across-protocol
  label: 'Across: Sponsored CCTP Src Periphery'
  code: verified
  code_url: https://etherscan.io/address/0x6769155b16f25d317819efef011e0a50a48e83c5#code
  copies: 1
  upgradeable: 'no'
  admin: '0xb524735356985d2f267fa010d681f061dff03715'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 216
impact: liveness
action: Replace the quote signer with setSigner before its account takes real code, unless the new code answers
  ERC-1271.
evidence_level: source
checks:
- id: sigcheck
  source: '0x6769155b16f25d317819efef011e0a50a48e83c5'
  file: contracts/periphery/mintburn/sponsored-cctp/SponsoredCCTPSrcPeriphery.sol
  line: 79
  has: if (!SponsoredCCTPQuoteLib.validateSignature($.signer, quote, signature)) revert InvalidSignature();
  says: depositForBurn checks the quote against the stored signer and reverts InvalidSignature
  for:
  - evidence-1
  - justification
  - what
- id: quotelib
  source: '0x6769155b16f25d317819efef011e0a50a48e83c5'
  file: contracts/libraries/SponsoredCCTPQuoteLib.sol
  line: 201
  has: return SignatureChecker.isValidSignatureNow(signer, typedDataHash, signature);
  says: the quote hash is checked with SignatureChecker against that signer
  for:
  - evidence-1
  - what
- id: ecdsa-first
  source: '0x6769155b16f25d317819efef011e0a50a48e83c5'
  file: node_modules/@openzeppelin/contracts-v4/utils/cryptography/SignatureChecker.sol
  lines:
  - 24
  - 28
  has: (error == ECDSA.RecoverError.NoError && recovered == signer) ||
  says: an ECDSA recovery equal to the signer is accepted first
  for:
  - what
- id: ecrecover
  source: '0x6769155b16f25d317819efef011e0a50a48e83c5'
  file: node_modules/@openzeppelin/contracts-v4/utils/cryptography/ECDSA.sol
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover builtin
  for:
  - what
- id: erc1271
  source: '0x6769155b16f25d317819efef011e0a50a48e83c5'
  file: node_modules/@openzeppelin/contracts-v4/utils/cryptography/SignatureChecker.sol
  lines:
  - 43
  - 45
  has: abi.encodeWithSelector(IERC1271.isValidSignature.selector, hash, signature)
  says: otherwise the signer itself is asked through ERC-1271
  for:
  - action
  - what
- id: setsigner
  source: '0x6769155b16f25d317819efef011e0a50a48e83c5'
  file: contracts/periphery/mintburn/sponsored-cctp/SponsoredCCTPSrcPeriphery.sol
  lines:
  - 129
  - 131
  has: function setSigner(address _signer) external onlyOwner {
  says: setSigner, for the owner only, replaces the stored signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: onlyowner
  source: '0x6769155b16f25d317819efef011e0a50a48e83c5'
  file: node_modules/@openzeppelin/contracts-v4/access/Ownable.sol
  lines:
  - 35
  - 37
  has: modifier onlyOwner() {
  says: onlyOwner lets only the owner's address through
  for:
  - notes
- id: signer
  call: '0x6769155b16f25d317819efef011e0a50a48e83c5'
  fn: signer()(address)
  is: '0xddb199ca909901299adcab370c3c8212cea80afe'
  says: the stored quote signer at the block
  for:
  - what
- id: signer-storage
  storage: '0x6769155b16f25d317819efef011e0a50a48e83c5'
  slot: '0xf0a1b42b86a218bb35dbc2254545839ce4b1bf1d3780b5099e3e0abfc7a5b200'
  is: '0x000000000000000000000000ddb199ca909901299adcab370c3c8212cea80afe'
  says: the signer is the first field of the contract's own storage
  for:
  - what
- id: signer-code
  code: '0xddb199ca909901299adcab370c3c8212cea80afe'
  is: empty
  says: the quote signer has no code at the block, so it signs with ECDSA
  for:
  - evidence-2
- id: signer-nonce
  nonce: '0xddb199ca909901299adcab370c3c8212cea80afe'
  is: 0
  says: the quote signer has never sent a transaction
  for:
  - evidence-2
- id: owner
  call: '0x6769155b16f25d317819efef011e0a50a48e83c5'
  fn: owner()(address)
  is: '0xb524735356985d2f267fa010d681f061dff03715'
  says: the owner that can call setSigner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-code
  code: '0xb524735356985d2f267fa010d681f061dff03715'
  is: contract
  says: the owner is a contract, so a live admin exists
  for:
  - evidence-2
- id: owner-safe
  call: '0xb524735356985d2f267fa010d681f061dff03715'
  fn: VERSION()(string)
  is: 1.3.0
  says: the owner answers as a Safe, version 1.3.0
  for:
  - evidence-2
- id: owner-threshold
  call: '0xb524735356985d2f267fa010d681f061dff03715'
  fn: getThreshold()(uint256)
  is: 3
  says: three signatures are needed to act for the owner
  for:
  - evidence-2
- id: owner-count
  call: '0xb524735356985d2f267fa010d681f061dff03715'
  fn: getOwners()(address[])
  is:
  - '0x72b32c1a6a75cbafae36c0ca8e763946d370e766'
  - '0x837219d7a9c666f5542c4559bf17d7b804e5c5fe'
  - '0x996267d7d1b7f5046543fede2c2db473ed4f65e9'
  - '0xcc400c09ecbac3e0033e4587bdfaabb26223e37d'
  - '0x868cf19464e17f76d6419acc802b122c22d2fd34'
  says: the owner Safe has five signing owners
  for:
  - notes
- id: deposit-tx
  tx: '0x6b761377564d0eac1aca04da18e2969006f8a7da04c3ab29fd869d0c3d844fb2'
  to: '0x97ccdbea4632140639ad5ea9b944aa034eb15fd4'
  ok: true
  says: the last deposit's transaction was sent to a router and succeeded
  for:
  - evidence-3
- id: deposit-log
  logs: '0x6769155b16f25d317819efef011e0a50a48e83c5'
  topic: '0xea13ffabfd15f5cd4925423116c7a022f5173777ce2b2e8f0dfc6802effe2bba'
  topics:
  - '0x1d5413279c891e8769441bb829f579aa50bf1b5e0ca523c7cc370768ee6a541a'
  from: 26433000
  to: 26434999
  count: 1
  has: e8cee45ac908350c478be3bc19ec4c0f8bb526e00a8e09a767fa2e24b71d251072efdd258a6655190748be189e3ccd518aa5a4bcb061b81d29866c81dbf4b4ce1b
  says: one quote-signed deposit in the 2,000 blocks to 26,434,999, the last in block 26,433,613
  for:
  - evidence-3
- id: recover
  call: '0x0000000000000000000000000000000000000001'
  data: '0x08355b3f8898532649c1d36bddd8c2a2d4f95f22fcd0700e23f9ae55eaf21601000000000000000000000000000000000000000000000000000000000000001be8cee45ac908350c478be3bc19ec4c0f8bb526e00a8e09a767fa2e24b71d251072efdd258a6655190748be189e3ccd518aa5a4bcb061b81d29866c81dbf4b4ce'
  is: '0x000000000000000000000000ddb199ca909901299adcab370c3c8212cea80afe'
  says: the signature that deposit carried recovers the stored signer
  for:
  - evidence-3
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: EIP-8151 stops ecrecover returning an account that holds real code
  for:
  - what
- id: team
  source: '0x6769155b16f25d317819efef011e0a50a48e83c5'
  file: contracts/interfaces/SponsoredCCTPInterface.sol
  line: 9
  has: '@custom:security-contact bugs@across.to'
  says: the contract's own interface names across.to as its security contact
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-6769155br, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-63, the reader who settled the row (also its author)
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: PQ-17, INFORMATIONAL: SponsoredCCTPSrcPeriphery checks every deposit''s quote against one signer
    stored at slot 0xf0a1...b200, 0xddb199ca909901299adcab370c3c8212cea80afe (an EOA with no code and nonce 0),
    through SignatureChecker.isValidSignatureNow (SponsoredCCTPQuoteLib.sol 201): ECDSA first, and for an account
    with code through ERC-1271. The signer is replaced only by setSigner, which is onlyOwner, and the owner is the
    live Safe 1.3.0 3-of-5 at 0xb524...; a deposit at block 26,433,613 shows the path live and its quote signature
    recovers the stored key. So a signer whose account takes real code that does not answer ERC-1271 loses the path
    until the owner rotates the key; a signer whose new account answers ERC-1271 keeps working. I corrected the
    card''s one overstated clause (it had said a 7702 delegation keeps working; the contract asks ERC-1271 for any
    code, so only a delegation that answers it keeps working). The project is named from the verified interface''s
    security-contact line naming across.to. The refuter agreed with no objection and recomputed the quote''s typed-data
    hash from the calldata. This is a different issue from the sender-gas card already filed for the same address;
    it does not rest on that gas failure and cites no replay.'
- who: "reader-63"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: depositForBurn checks the quote against the signer stored at MainStorage 0xf0a1...b200 through SignatureChecker.isValidSignatureNow (ECDSA, then ERC-1271 for an account with code), setSigner is onlyOwner on the live 3-of-5 Safe 0xb524, the signer 0xddb199ca has no code and nonce 0, and a real deposit at block 26,433,613 recovers that key."
  claims: "1936a0a9d5fb8d7c56d9ae832aa0c5a18fa563a962fc2028b6aa308debdb6245"
related: []
---

## What happens

A deposit here needs a quote signed by one key kept in storage, checked with ECDSA and then, if that account has code, through ERC-1271. If the key's account takes real code that does not answer ERC-1271, deposits are refused until the owner replaces the key.

## Evidence

- The [verified source](https://etherscan.io/address/0x6769155b16f25d317819efef011e0a50a48e83c5#code) checks each quote against the stored signer and reverts with InvalidSignature when the check fails.
- The owner, a 3-of-5 Safe, can replace the key with [setSigner](https://etherscan.io/address/0x6769155b16f25d317819efef011e0a50a48e83c5#code); the signer 0xddb199ca… has no code and has never sent a transaction.
- A [real deposit](https://etherscan.io/tx/0x6b761377564d0eac1aca04da18e2969006f8a7da04c3ab29fd869d0c3d844fb2) in block 26,433,613 took this signed path: the quote signature in it recovers the stored key.

## Reviewer notes

### Mechanism

depositForBurn (SponsoredCCTPSrcPeriphery.sol 77-123) first checks the quote with SponsoredCCTPQuoteLib.validateSignature on the signer held in MainStorage (line 79) and reverts InvalidSignature when it returns false. The library hashes the quote (lines 172-200) and calls OpenZeppelin 4.9 SignatureChecker.isValidSignatureNow (line 201), which accepts an ECDSA recovery equal to the signer (SignatureChecker lines 24-28) and otherwise asks the signer through ERC-1271 (lines 43-48). The signer is the first field of MainStorage at 0xf0a1...b200; only the constructor (line 52) and setSigner (lines 129-131, onlyOwner) write it. At the block the signer 0xddb199ca... has no code and nonce 0, and the owner is a Safe 1.3.0 with 3 of 5 owners. Under EIP-8151 an account with real code no longer recovers, so quotes from a signer whose new code does not answer isValidSignature for the quote hash are refused; a 7702 delegation still recovers. The quote is checked and its nonce consumed in the same call (lines 79-95), so no signature is rechecked later.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: A direct call that does the same act for the signer (which would make this a lost signed shortcut rather than a rotation notice): none. The key only signs quotes off chain; depositForBurn is the only function that moves tokens and it needs that signature first (line 79), and setSigner only replaces the key.
- Ruled out: A signature another party holds and this contract rechecks later: the quote is checked and its nonce consumed in the same call (lines 79-95), so it is not a rechecked-signature row.
- Ruled out: A signer with code today: 0xddb199ca... has no code and nonce 0, so the change reaches it and it signs with ECDSA now.
- Ruled out: A dead or unreachable owner: owner() is the Safe 0xb524..., version 1.3.0, threshold 3 of 5, so setSigner can be called.
- Ruled out: A gas amount fixed in this contract: the scan finds none; the separate sender-gas row on this address is a different issue and is not re-argued here.
- Ruled out: The study's replay of 0xd4b2...2aad: not cited, because the published replay record has no run of it and its under-change run fails for more than one possible reason, so it does not isolate this contract's signature check.
- Ruled out: Copies and proxies: the dossier lists no other address running this code and no proxy; the code is this address's own.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
