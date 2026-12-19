---
id: contract-adf2ede5-signed-shortcut-lost
format: 2
title: Aurus Token holders lose signed transfers once their accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only for a holder that moves its account to real code; a direct transfer stays open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xadf2ede56b77cd6c801634d90b7830c135a0a1fc'
  code: bytecode
  code_url: https://etherscan.io/address/0xadf2ede56b77cd6c801634d90b7830c135a0a1fc#code
  copies: 1
  upgradeable: 'no'
  admin: '0x4650fce1337c531ba3ee2346016698438a5e37e3'
value:
  usd: 637
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders whose accounts will take real code to transfer directly instead of signing delegated transfers.
evidence_level: bytecode
checks:
- id: bdt-sel
  selector: '0xadf2ede56b77cd6c801634d90b7830c135a0a1fc'
  fn: betaDelegatedTransfer(bytes,address,uint256,uint256,uint256,uint256)
  says: the token has a signed delegated transfer
  for:
  - action
  - evidence-1
  - what
- id: ecrecover
  bytecode: '0xadf2ede56b77cd6c801634d90b7830c135a0a1fc'
  has: 5afa1580156136c6573d6000803e3d6000fd5b5050604051601f190151925050600160a060020a0382161515613759576040805160e560020a62461bcd
  says: the code's one recovery gets all remaining gas, and a zero recovered address jumps to a revert
  for:
  - evidence-1
  - justification
  - what
- id: from-str
  bytecode: '0xadf2ede56b77cd6c801634d90b7830c135a0a1fc'
  has: 6572726f722064657465726d696e696e672066726f6d20616464726573732066
  says: 'the revert reason ''error determining from address from signature'': the payer is the address the signature
    recovers'
  for:
  - evidence-1
  - what
- id: funds-str
  bytecode: '0xadf2ede56b77cd6c801634d90b7830c135a0a1fc'
  has: 696e73756666696369656e742066756e6473206f7220626164207369676e6174
  says: 'the revert reason ''insufficient funds or bad signature'': the recovered payer''s balance must cover the
    transfer'
  for:
  - evidence-1
  - what
- id: wl-revert
  call: '0xadf2ede56b77cd6c801634d90b7830c135a0a1fc'
  fn: betaDelegatedTransfer(bytes,address,uint256,uint256,uint256,uint256)(bool)
  args:
  - '0x111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111b'
  - '0x000000000000000000000000000000000000beef'
  - '1'
  - '0'
  - '0'
  - '99999999'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: Beta feature only accepts whitelisted delegates
  says: a caller that is not a whitelisted delegate is refused before the signature is read
  for:
  - evidence-1
  - what
- id: transfer-call
  call: '0xadf2ede56b77cd6c801634d90b7830c135a0a1fc'
  fn: transfer(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000beef'
  - '1'
  from: '0x4650fce1337c531ba3ee2346016698438a5e37e3'
  is: 'true'
  says: a holder moves its own tokens by calling transfer, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: whitelister-zero
  call: '0xadf2ede56b77cd6c801634d90b7830c135a0a1fc'
  fn: betaDelegateWhitelister()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no delegate whitelister is set at the block
  for:
  - evidence-3
  - what
- id: wl-only
  call: '0xadf2ede56b77cd6c801634d90b7830c135a0a1fc'
  fn: whitelistBetaDelegate(address)()
  args:
  - '0x000000000000000000000000000000000000beef'
  from: '0x4650fce1337c531ba3ee2346016698438a5e37e3'
  reverts_with: onlyBetaDelegateWhitelister
  says: only the whitelister can add a delegate, not even the owner directly
  for:
  - what
- id: set-wl-owner
  call: '0xadf2ede56b77cd6c801634d90b7830c135a0a1fc'
  data: '0x97d60d56000000000000000000000000000000000000000000000000000000000000beef'
  from: '0x4650fce1337c531ba3ee2346016698438a5e37e3'
  is: ''
  says: the owner can name a whitelister (setBetaDelegateWhitelister succeeds from it)
  for:
  - evidence-3
  - what
- id: owner
  call: '0xadf2ede56b77cd6c801634d90b7830c135a0a1fc'
  fn: owner()(address)
  is: '0x4650fce1337c531ba3ee2346016698438a5e37e3'
  says: the owner at the block
  for:
  - evidence-3
- id: owner-nonce
  nonce: '0x4650fce1337c531ba3ee2346016698438a5e37e3'
  is: 45
  says: the owner is an account that has sent 45 transactions, a live key
  for:
  - what
- id: supply
  call: '0xadf2ede56b77cd6c801634d90b7830c135a0a1fc'
  fn: totalSupply()(uint256)
  is: '1050000000000000001001'
  says: the token's supply
  for:
  - whose
- id: owner-bal
  call: '0xadf2ede56b77cd6c801634d90b7830c135a0a1fc'
  fn: balanceOf(address)(uint256)
  args:
  - '0x4650fce1337c531ba3ee2346016698438a5e37e3'
  is: '40000000000000000000'
  says: the owner holds 40 Au
  for:
  - whose
- id: self-bal
  call: '0xadf2ede56b77cd6c801634d90b7830c135a0a1fc'
  fn: balanceOf(address)(uint256)
  args:
  - '0xadf2ede56b77cd6c801634d90b7830c135a0a1fc'
  is: '1010000000000000001001'
  says: the contract itself holds 1,010 Au, so the owner and the contract hold the whole supply
  for:
  - whose
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-adf2ede5, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-34, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Aurus Token (Au, unverified code, read from the bytecode): betaDelegatedTransfer lets a whitelisted
    delegate move tokens from the address its ECDSA recovery returns (all remaining gas, no ERC-1271), and transfer
    works directly. A holder whose account takes real code loses only the signed path: a migration notice (PQ-19),
    re-rated from the old LOW to INFORMATIONAL. Dormant: no delegate whitelister is set, and the owner (no code,
    45 transactions) can name one. The 0.168 PAXG held and all Au outside the contract sit with the owner (operator).
    A candidate: unverified code. The refuter agreed. Read by the reader; no correction.'
- who: "reader-34"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: betaDelegatedTransfer pays from the ECDSA-recovered address (bytecode strings, whitelist revert), transfer works directly, whitelister unset but owner (live, nonce 45) can set one"
  claims: "17d9f64250d1eea3605ebfdfecfac0e60537a39acfd632d0abd8cae84eba0bd1"
related: []
---

## What happens

Aurus Token lets a whitelisted delegate move a holder's tokens on the holder's ECDSA signature; a direct transfer also works. A holder whose account takes real code loses the signed path; an EIP-7702 delegation still works. The path is dormant: no whitelister is set, though the owner can name one.

## Evidence

- [betaDelegatedTransfer](https://etherscan.io/address/0xadf2ede56b77cd6c801634d90b7830c135a0a1fc#code) serves only whitelisted delegates and moves tokens from the address the ECDSA signature recovers.
- [transfer](https://etherscan.io/address/0xadf2ede56b77cd6c801634d90b7830c135a0a1fc#code) lets a holder move its own tokens with no signature.
- No delegate whitelister is set; the [owner](https://etherscan.io/address/0x4650fce1337c531ba3ee2346016698438a5e37e3) can name one.

## Reviewer notes

### Mechanism

Unverified code, read from the bytecode (a Paxos-style token, name 'Aurus Token', symbol 'Au'). betaDelegatedTransfer (0x21ab11f7) and its batch form require a 65-byte signature, not paused, and msg.sender whitelisted as a beta delegate ('Beta feature only accepts whitelisted delegates'), then hash the transfer with the stored EIP-712 domain and call the ecrecover precompile with all remaining gas (the code's only GAS then STATICCALL). The recovered address is the payer: it must be non-zero ('error determining from address from signature'), hold value plus fee ('insufficient funds or bad signature') and match its next sequence number ('incorrect seq'). No address is compared with it, so a holder whose account has real code simply cannot pay this way. transfer (0xa9059cbb) moves the caller's own tokens with no signature. whitelistBetaDelegate requires the betaDelegateWhitelister, which is zero at the block; setBetaDelegateWhitelister is callable by the owner, an EOA with 45 transactions. Holdings: of 1,050 Au, the contract holds 1,010 and the owner 40, the whole supply; the contract also holds 0.168 PAXG (its stored token, used by the buy and sell functions), about $637.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: the code has one STATICCALL of the recovery's shape and no isValidSignature selector.
- Ruled out: a break with nobody migrating: the recovery gets all remaining gas (GAS before STATICCALL), no constant.
- Ruled out: a closed path: no whitelister is set, but the owner is a live EOA and setBetaDelegateWhitelister succeeds from it at the block, so the path can reopen; Blockscout shows no whitelisting event among the address's 19 logs.
- Ruled out: another signed act: buy and sell require the caller to be the user named ('Only user can buy'/'Only user can sell'); supply, fee, freeze and ownership functions are role-gated, not signature-gated.
- Ruled out: a proxy: the address runs its own code, upgradeable no; no copies are listed in the dossier.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
