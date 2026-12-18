---
id: bootyclaim-a1a16953-rotate-signer-before-migrating
format: 2
title: BootyClaim payouts stop if its signer moves to real code unrotated
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer moves its account to real code; the owner can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa1a16953a980123dc9dbe34d21e5b507dec241ef'
  name: BootyClaim
  code: verified
  code_url: https://etherscan.io/address/0x9eafad32e91f59cfe3e764254e3ed163a98ab55b#code
  proxy_of: '0x9eafad32e91f59cfe3e764254e3ed163a98ab55b'
  copies: 1
  upgradeable: 'yes'
  admin: '0x63c8fd14963a6f7554370bf20d9a0bd92f4d9666'
value:
  usd: 7541
  whose: users
  basis: held
activity: {}
impact: liveness
action: Call setSigner with a new key before the signer account 0xf29302de moves to real code.
evidence_level: source
checks:
- id: recover
  source: '0x9eafad32e91f59cfe3e764254e3ed163a98ab55b'
  file: contracts/BootyClaim/BootyClaim.sol
  lines:
  - 39
  - 45
  has: '!= signer'
  says: checkValidity recovers the signature with ECDSA and reverts unless it equals the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: withdraw
  source: '0x9eafad32e91f59cfe3e764254e3ed163a98ab55b'
  file: contracts/BootyClaim/BootyClaim.sol
  line: 57
  has: checkValidity(signature, action);
  says: withdraw requires the signer's signature
  for:
  - evidence-1
  - what
- id: transfer
  source: '0x9eafad32e91f59cfe3e764254e3ed163a98ab55b'
  file: contracts/BootyClaim/BootyClaim.sol
  line: 62
  has: IERC20(_tokenAddress).safeTransfer(msg.sender, _amount);
  says: withdraw pays the claiming user
  for:
  - what
  - whose
- id: setsigner
  source: '0x9eafad32e91f59cfe3e764254e3ed163a98ab55b'
  file: contracts/BootyClaim/BootyClaim.sol
  lines:
  - 75
  - 77
  has: function setSigner(address _newSigner) external onlyOwner {
  says: the owner can replace the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0xa1a16953a980123dc9dbe34d21e5b507dec241ef'
  fn: owner()(address)
  is: '0x1c593c369136264Abfb908b4B20e74c9a5949417'
  says: the owner that can call setSigner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownernonce
  nonce: '0x1c593c369136264abfb908b4b20e74c9a5949417'
  min: 1930
  says: the owner account has sent transactions
  for:
  - notes
- id: signer
  call: '0xa1a16953a980123dc9dbe34d21e5b507dec241ef'
  fn: signer()(address)
  is: '0xF29302dE2cE6f8E579A1A13033AdB34650181C74'
  says: the stored signer at the block
  for:
  - action
  - what
- id: signercode
  code: '0xf29302de2ce6f8e579a1a13033adb34650181c74'
  is: empty
  says: the signer has no code at the block
  for:
  - notes
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa1a16953a980123dc9dbe34d21e5b507dec241ef'
  is: '7542498905'
  says: the proxy holds 7,542.5 USDC
  for:
  - what
  - whose
- id: supported
  call: '0xa1a16953a980123dc9dbe34d21e5b507dec241ef'
  fn: supportedTokens(address)(bool)
  args:
  - '0xA0b86991c6218b36c1d19D4a2e9Eb0cE3606eB48'
  is: 'true'
  says: USDC is a token users can claim
  for:
  - what
  - whose
- id: proxyadmin
  call: '0x63c8fd14963a6f7554370bf20d9a0bd92f4d9666'
  fn: owner()(address)
  is: '0x1c593c369136264Abfb908b4B20e74c9a5949417'
  says: the same account owns the ProxyAdmin that can upgrade the proxy
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-a1a16953, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-28, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as a migration notice (INFORMATIONAL, PQ-17). The BootyClaim proxy runs verified code that pays
    a claim only when an ECDSA signature equals the stored signer 0xf29302de (no code), with no ERC-1271 path; the
    owner 0x1c593c36 (1,930 transactions, also the ProxyAdmin owner) can replace it with setSigner. It holds 7,542.5
    USDC that only signed user withdrawals take out (users). Activity not established. The refuter agreed, with
    no objections.'
- who: "reader-28"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: checkValidity (BootyClaim.sol:39-45) compares ECDSA.recover with the stored signer; setSigner (75-77) is onlyOwner and owner 0x1c593c36 is a live EOA"
  claims: "1738567a11ddcae622c85def65ff3e5031024ede3acc43ebd44ece1835de4223"
related: []
---

## What happens

This claim contract pays a user tokens only with an ECDSA signature from one stored signer key. It holds USDC that users can claim. If that signer's account moves to real code, claims fail until the owner sets a new signer; an EIP-7702 delegation keeps working.

## Evidence

- [checkValidity](https://etherscan.io/address/0x9eafad32e91f59cfe3e764254e3ed163a98ab55b#code) recovers the claim signature with ECDSA and reverts unless it equals the stored signer.
- The [owner](https://etherscan.io/address/0x1c593c369136264abfb908b4b20e74c9a5949417) can replace the signer with setSigner.

## Reviewer notes

### Mechanism

withdraw (BootyClaim.sol, lines 47-65) requires a supported token, builds the action string 'booty-claim_<token>_<maxAmount>' and calls checkValidity (lines 39-45), which recovers an eth_sign signature over keccak256(msg.sender, action) with OpenZeppelin ECDSA.recover and reverts unless the result equals the stored signer. It then transfers the amount to msg.sender, capped by the signed maxAmount. setSigner (lines 75-77, onlyOwner) replaces the signer. At the block the proxy's signer is 0xf29302de (no code, nonce 0, so it only signs off chain), its owner is the account 0x1c593c36 (no code, nonce 1,930), which also owns the ProxyAdmin 0x63c8fd14; USDC is a supported token and the proxy holds about 7,542 USDC.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or second path for a signer with code: checkValidity only compares ECDSA.recover with signer (lines 39-45), and withdraw is the only function that moves tokens (line 62).
- Ruled out: an unused address: this proxy is initialized with its own signer and owner and holds USDC; its implementation 0x9eafad32 was removed separately as locked.
- Ruled out: a key already with code: the signer 0xf29302de has no code at the block.
- Ruled out: a break with nobody migrating: the recovery uses OpenZeppelin ECDSA.recover through a normal staticcall with all gas, no fixed gas amount.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
