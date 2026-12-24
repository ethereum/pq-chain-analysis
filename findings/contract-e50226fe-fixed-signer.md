---
id: contract-e50226fe-fixed-signer
format: 2
title: NFT redemptions stop if their fixed signing key moves to real code
status: candidate
severity: INFORMATIONAL
justification: 'If the key takes real code, NFT holders lose the redemption and cannot make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe50226fefcc9ccbd3a216b5256679f9df1e37132'
  code: bytecode
  code_url: https://etherscan.io/address/0xe50226fefcc9ccbd3a216b5256679f9df1e37132#code
  copies: 2
  family: c25530ab34591deaf0b2fc6479ee3693
  upgradeable: 'no'
  admin: '0xdff747e2c5e5acd9479e3db59c4dc87b1f9abaa9'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Authorize a new redeemer with another signing key through setAuthorizedCaller before this key's account
  moves to real code.
evidence_level: bytecode
checks:
- id: signer-const
  bytecode: '0xe50226fefcc9ccbd3a216b5256679f9df1e37132'
  has: 733f93dbe17b6ebeb073759288b52504d92192e10514
  says: the recovered signer is compared (EQ) with the address 0x3f93...e105 pushed as a constant in the code
  for:
  - evidence-1
  - justification
  - what
- id: no1271
  selector: '0xe50226fefcc9ccbd3a216b5256679f9df1e37132'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 isValidSignature call
  for:
  - evidence-1
  - justification
  - what
- id: storage-call
  bytecode: '0xe50226fefcc9ccbd3a216b5256679f9df1e37132'
  has: 733fb1fdc9d48fb08c20ab415a191e0fb499fea06890631e9a6950
  says: after the signature check the code calls redeem(address,uint256) on the record contract 0x3fb1...a068
  for:
  - what
- id: not-authorized
  call: '0x3fb1fdc9d48fb08c20ab415a191e0fb499fea068'
  data: '0x1e9a695000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001'
  from: '0xe50226fefcc9ccbd3a216b5256679f9df1e37132'
  reverts_with: Caller not authorized
  says: the record contract refuses redeem from this contract at the block
  for:
  - evidence-2
  - what
- id: auth-slot
  storage: '0x3fb1fdc9d48fb08c20ab415a191e0fb499fea068'
  slot: '0x82f8bbecb03968886672d926d17479535258340607114eaf37a8ef03ceb10243'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: this contract's entry in the record contract's authorized-caller mapping (slot 2) is false
  for:
  - evidence-2
  - what
- id: set-auth
  call: '0x3fb1fdc9d48fb08c20ab415a191e0fb499fea068'
  fn: setAuthorizedCaller(address)()
  args:
  - '0xe50226fefcc9ccbd3a216b5256679f9df1e37132'
  from: '0xdff747e2c5e5acd9479e3db59c4dc87b1f9abaa9'
  is: []
  says: the record contract's owner can call setAuthorizedCaller for this contract without a revert
  for:
  - action
  - what
- id: owner-live
  call: '0x3fb1fdc9d48fb08c20ab415a191e0fb499fea068'
  fn: owner()(address)
  is: '0xdff747e2c5e5acd9479e3db59c4dc87b1f9abaa9'
  says: the record contract's owner is 0xdff7...baa9
  for:
  - action
  - what
- id: owner-nonce
  nonce: '0xdff747e2c5e5acd9479e3db59c4dc87b1f9abaa9'
  is: 10
  says: the owner is an account that has sent transactions
  for:
  - what
- id: signer-code
  code: '0x3f93dbe17b6ebeb073759288b52504d92192e105'
  is: empty
  says: the signing key's account has no code at the block
  for:
  - evidence-1
  - justification
  - what
- id: held
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xe50226fefcc9ccbd3a216b5256679f9df1e37132'
  is: '0'
  says: the contract holds no ETH; users pay only when they redeem
  for:
  - notes
- id: withdraw-owner
  call: '0xe50226fefcc9ccbd3a216b5256679f9df1e37132'
  fn: withdraw()()
  from: '0xdff747e2c5e5acd9479e3db59c4dc87b1f9abaa9'
  is: []
  says: the owner can withdraw the balance
  for:
  - whose
- id: withdraw-other
  call: '0xe50226fefcc9ccbd3a216b5256679f9df1e37132'
  fn: withdraw()()
  from: '0x3f93dbe17b6ebeb073759288b52504d92192e105'
  reverts_with: 'Ownable: caller is not the owner'
  says: nobody else can withdraw
  for:
  - whose
- id: owner-here
  call: '0xe50226fefcc9ccbd3a216b5256679f9df1e37132'
  fn: owner()(address)
  is: '0xdff747e2c5e5acd9479e3db59c4dc87b1f9abaa9'
  says: the same operator owns this contract
  for:
  - whose
- id: "who-sends"
  tx: "0xde3e270ec6c68753bb4224483a4cbfe78e295985ad4486c796f0c3564a4fa566"
  to: "0xe50226fefcc9ccbd3a216b5256679f9df1e37132"
  ok: true
  says: "an account other than the key sent this signed call, and it succeeded"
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
  rating: MEDIUM
  pattern: PQ-17
reviews:
- who: r-e50226fe, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: action: left empty; it should say e.g. ''Keep the signing key''s account free of code; to change
    the key, deploy a new redeemer and authorize it in the record contract.''; whose: should be operator; the price
    is forwarded at once and only the fee stays, which only the owner can withdraw (the card was edited after this
    answer)'
- who: reader-21, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified NFT redeemer (judged from bytecode): both redeem functions require the recovered signer
    to equal a constant 0x3f93...e105, with no ERC-1271 path and no setter. Migration notice (PQ-17), re-rated from
    MEDIUM to INFORMATIONAL; redemptions are paused today because the record contract no longer authorizes this
    caller, and its live owner can allow it again. Corrections from the refuter: whose changed from users to operator
    (only the fee stays here and only the owner withdraws it), and the empty action now says to authorize a new
    redeemer with another key through setAuthorizedCaller; the question about who holds the key was dropped. Stays
    a candidate on bytecode evidence.'
- who: "reader-21"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: signer-const shows the only accept branch EQs fixed key 0x3f93...e105, no1271 rules out ERC-1271; set-auth shows the owner can reopen the paused path"
  claims: "eb5d75d0ad8b0eeb44a419052b6252bb4b3bf09eeff15782d79fb371b967e370"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: NFT holders hold the key's signature and lose the redemption; the who-sends check shows the sender is not the key; no direct call replaces the key; liveness: impact read at the block"
  claims: "5ed5bc10b5c3c4676fd71f71bd18e4af4dea5513831a77898719ee834f5e886d"
related: []
---

## What happens

NFT holders redeem tokens here, paying in ETH, with a signature from one key fixed in the code. If that key's account takes real code, redemptions fail. NFT holders cannot make it vouch. Redemptions are paused today: the record contract refuses this caller; its owner can allow it again.

## Evidence

- [The code](https://etherscan.io/address/0xe50226fefcc9ccbd3a216b5256679f9df1e37132#code) compares the recovered signer with one fixed address and has no other way to approve a redemption.
- [The record contract](https://etherscan.io/address/0x3fb1fdc9d48fb08c20ab415a191e0fb499fea068#code) rejects redemptions from this contract with "Caller not authorized".

## Reviewer notes

### Mechanism

Both redeem functions (selectors 0x6d63fe94 for ERC-721, 0x9429cf0e for ERC-1155) check that the token is not yet redeemed (isRedeemed on 0x3fb1...a068), that msg.value equals price plus fee, that the deadline has not passed, and that the caller owns the token. They then build an EIP-712 digest, recover the signer with OpenZeppelin ECDSA (precompile STATICCALL with all remaining gas, so no fixed gas amount), and require it to equal the PUSH20 constant 0x3f93dbe17b6ebeb073759288b52504d92192e105 (revert 'Signature invalid or unauthorized'). On a match they call redeem(address,uint256) on 0x3fb1...a068 and send the price to a payee argument. The record contract's redeem requires msg.sender to be in its authorized-caller mapping (slot 2). That entry is false for this contract at the block, so every redemption reverts today. setAuthorizedCaller (0xcf8fbec9) on the record contract is onlyOwner and toggles that entry; its owner 0xdff7...baa9 is an EOA with nonce 10, the same owner as this contract. The signer constant cannot be changed: this contract has no proxy and no setter for it. Amended text: NFT holders send the key's signature and lose the redemption when it is refused; the key does not lose, they cannot make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: the ERC-1271 selector 0x1626ba7e is absent from the code, and the only accept branch is equality with the constant.
- Ruled out: a fixed gas amount for the recovery: the STATICCALL to the precompile passes GAS (all remaining gas).
- Ruled out: the path being closed for good: the record contract's live owner can authorize this caller again with setAuthorizedCaller (simulated from the owner, it does not revert).
- Ruled out: a key that is already a contract: the signer has no code and nonce 0 at the block.
- Ruled out: funds locked: the contract holds no ETH at the block; withdraw() is onlyOwner and sends any balance to the owner.

### Questions

- The code is unverified and was judged from bytecode; a second reading should confirm the redeem path before the card is confirmed.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: moved back from fixed/ with unfixed third-party: the one who loses cannot make the key vouch, and no direct call replaces it (#4903).
