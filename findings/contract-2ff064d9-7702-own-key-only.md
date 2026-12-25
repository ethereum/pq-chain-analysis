---
id: contract-2ff064d9-7702-own-key-only
format: 2
title: This account loses its signatures and its ETH if it takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation
  instead.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2ff064d951996c9fe70d6ba22d8684f37b2e24ec'
  code: bytecode
  code_url: https://etherscan.io/address/0x2ff064d951996c9fe70d6ba22d8684f37b2e24ec#code
  copies: 2
  family: '0x780d99c575b9661c524b7e31ea99c69ed05e087b8cb29a67098a72e5d92dadda'
value:
  usd: 507
  whose: users
  basis: held
activity: {}
impact: funds-locked
action: Keep the EIP-7702 delegation, or move the ETH and PNK out, before this account takes real code.
evidence_level: bytecode
checks:
- id: deleg
  code: '0x2ff064d951996c9fe70d6ba22d8684f37b2e24ec'
  is: delegation
  target: '0x2a0fbbc71705780cb813a5936b881a6c537c87b4'
  says: the account's code is an EIP-7702 delegation to 0x2a0fbbc7
  for:
  - action
  - evidence-3
  - justification
  - what
  - whose
- id: nonce
  nonce: '0x2ff064d951996c9fe70d6ba22d8684f37b2e24ec'
  is: 378
  says: the account's key has sent 378 transactions
  for:
  - evidence-3
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x2ff064d951996c9fe70d6ba22d8684f37b2e24ec'
  is: '274947707224951451'
  says: the account holds about 0.275 ETH
  for:
  - action
  - evidence-3
  - what
- id: pnk
  call: '0x93ed3fbe21207ec2e8f2d3c3de6e058cb73bc04d'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2ff064d951996c9fe70d6ba22d8684f37b2e24ec'
  is: '27000897211216979013344'
  says: the account holds about 27,000 PNK
  for:
  - action
  - what
- id: cmp
  bytecode: '0x2a0fbbc71705780cb813a5936b881a6c537c87b4'
  has: 6001600160a01b03811630145b6107b5576001600160e01b03196107be565b630b135d3f60e11b
  says: isValidSignature returns the ERC-1271 magic only when the recovered address equals ADDRESS, the account
    running the code
  for:
  - evidence-1
  - justification
  - what
- id: foreign
  call: '0x2ff064d951996c9fe70d6ba22d8684f37b2e24ec'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x03dfd69df59f8866f74cf726378094b85892fae7aaa3c71d6a7789c9006f27dc68fd9faa164143234dac538c2c92fabac4d63d2c563ccc4e55b929f0d69520051b'
  is: '0xffffffff'
  says: at this account a valid signature by another key is refused
  for:
  - evidence-1
  - what
- id: gate
  bytecode: '0x2a0fbbc71705780cb813a5936b881a6c537c87b4'
  has: 333014801590610454575061043e610d9f565b6001600160a01b0316336001600160a01b031614155b
  says: the bridging functions run only for a caller that is the account itself or the stored operator
  for:
  - evidence-2
- id: setop
  bytecode: '0x2a0fbbc71705780cb813a5936b881a6c537c87b4'
  has: 333014610f1357604051631eb49d6d60e11b815260040160405180910390fd
  says: setOperator reverts unless the caller is the account itself
  for:
  - evidence-2
- id: op
  call: '0x2ff064d951996c9fe70d6ba22d8684f37b2e24ec'
  fn: operator()(address)
  is: '0x373a69E42c0904E54F6Fc5f886EF06853299DD19'
  says: the account has an operator set
  for:
  - evidence-2
- id: gnosis
  bytecode: '0x2a0fbbc71705780cb813a5936b881a6c537c87b4'
  has: 63ad58bdd160e01b81527393ed3fbe21207ec2e8f2d3c3de6e058cb73bc04d60048201523060248201
  says: the Gnosis bridge call relays PNK (0x93ed3fbe) to ADDRESS, the account itself
  for:
  - evidence-2
  - what
- id: arb
  bytecode: '0x2a0fbbc71705780cb813a5936b881a6c537c87b4'
  has: 7372ce9c846789fdb6fc1f34ac4ad25dd9ef7031ef6001600160a01b0316634fb1a07b347393ed3fbe21207ec2e8f2d3c3de6e058cb73bc04d3330
  says: the Arbitrum gateway call sends PNK to ADDRESS, the account itself, with the caller's msg.value and the
    caller as refund address
  for:
  - evidence-2
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
  - justification
  - what
- id: eip3607
  ref: https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md
  says: an account with real code cannot send transactions
  for:
  - action
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-2ff064d9, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-34, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: An EIP-7702 account delegating to the code 0x2a0fbbc7 (removed earlier as never used on its own):
    its ERC-1271 check accepts only a signature that recovers to the account itself, and setOperator and bridging
    need the account''s own call or a stored operator; as real code its key would stop counting (PQ-20), INFORMATIONAL.
    It holds 0.275 ETH and 27,000 PNK, which nobody else can move without its signature (the operator can bridge
    PNK only back to this same address). The refuter agreed. A candidate: unverified delegate.'
- who: "reader-34"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: delegate isValidSignature accepts only a signature recovering ADDRESS (cmp; another key gets 0xffffffff at the account); no stored key or other ERC-1271 path; delegation and balances confirmed."
  claims: "af8962d152c30200c4eba26491f97ac1dc8a7854e6653fb4b1d63f0366626a7d"
- who: "skylenet:T-01a2824c-d277-7730-9dc6-3e689894cfad, DeepSeek"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: second reading from the checks: The delegated code answers a signature as valid only when it recovers the account's own address. All 13 checks re-ran ok on the node at block 26,438,999."
  claims: "adcd80bc513569d297dffd61879bcad76ad271e88cc4ca3f3c21fcd2d0de99a8"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Only copies (1 to 2) and family changed: every account on the delegate at the card's block by XATU's code changes, each read on the node; the note naming the old count follows it."
  claims: "e8f4151d0888be5c096f234467addd56e4ccd6fdf69890bf06731308c6451839"
related: []
---

## What happens

This account runs unverified PNK bridging logic through an EIP-7702 delegation, which keeps working. Its ERC-1271 check accepts only signatures that recover the account itself. As real code its key would count for nothing and it could not send; it holds about 0.275 ETH and 27,000 PNK.

## Evidence

- The [delegated code](https://etherscan.io/address/0x2a0fbbc71705780cb813a5936b881a6c537c87b4#code) answers a signature as valid only when it recovers the account's own address.
- Its [stored operator](https://etherscan.io/address/0x373a69e42c0904e54f6fc5f886ef06853299dd19) can still bridge the account's PNK, only to the same address on Gnosis or Arbitrum; only the account can replace it.
- The [account](https://etherscan.io/address/0x2ff064d951996c9fe70d6ba22d8684f37b2e24ec) delegates to this code, has sent 378 transactions and holds about 0.275 ETH.

## Reviewer notes

### Mechanism

The account is an EOA (nonce 378) whose code is the EIP-7702 indicator to 0x2a0fbbc7 (unverified, 7,205 bytes). The only recovery is in isValidSignature: it calls the ecrecover precompile with all remaining gas and returns the ERC-1271 magic only when the recovered address is non-zero and equals ADDRESS. The other state-changing functions are PNK bridging calls (Gnosis omnibridge relayTokens and the Arbitrum gateway router, both to ADDRESS, the account itself, on the other chain) and run only for a caller that is the account itself or the operator in a namespaced slot; setOperator runs only when the account calls itself. Every CALL in the code sends value 0 except the Arbitrum call, which forwards the caller's own msg.value; no function spends the account's ETH. Under EIP-8151 ecrecover returns nothing for an account with real code, so if this account took the logic as real code it would answer every signature as invalid, could not send transactions (EIP-3607), and could no longer replace its operator; the operator could still bridge its PNK to the same address on Gnosis or Arbitrum.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 call to another signer or a stored key: the only recovery compares with ADDRESS; a valid signature by another key gets 0xffffffff at this account.
- Ruled out: breaks-by-itself: the recovery's STATICCALL forwards GAS, no constant; the row has no replays.
- Ruled out: unused: the account's key has sent 378 transactions and it holds about 0.275 ETH and 27,000 PNK at the block.
- Ruled out: liveness only: the operator can move PNK only to the same address on another chain, and no function moves the account's ETH, so funds-locked fits.
- Ruled out: the delegate address 0x2a0fbbc7 itself was removed in review as not used on its own; the dossier listed no other account delegating to this code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: confirmed by a reader of another model family (DeepSeek).
- 2026-12-24: copies 1 -> 2, every account on the delegate at block 26,438,999 (#3670).
