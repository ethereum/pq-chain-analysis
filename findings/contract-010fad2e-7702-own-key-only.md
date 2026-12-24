---
id: contract-010fad2e-7702-own-key-only
format: 2
title: USDT account's own signatures stop counting if it moves to real code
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
  address: '0x010fad2e907d03a0bcec613614ab6b740621f83f'
  code: verified
  code_url: https://etherscan.io/address/0xb8d88407e877f2573cd438874c4b4f8b7bc5486a#code
  copies: 55
  family: '0x19b861ccb8aa92a3ef951ed7cbb124abb80804b54f355831703a5d51dc7878c6'
value:
  usd: 1
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Keep the EIP-7702 delegation, or move the USDT out, before this account takes real code.
evidence_level: source
checks:
- id: deleg
  code: '0x010fad2e907d03a0bcec613614ab6b740621f83f'
  is: delegation
  target: '0xb8d88407e877f2573cd438874c4b4f8b7bc5486a'
  says: the account's code is an EIP-7702 delegation to GaslessUsdt
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: usdt
  call: '0x010fad2e907d03a0bcec613614ab6b740621f83f'
  fn: USDT()(address)
  args: []
  is: '0xdAC17F958D2ee523a2206206994597C13D831ec7'
  says: the account's logic handles Tether USD only
  for:
  - what
- id: ecrec
  source: '0xb8d88407e877f2573cd438874c4b4f8b7bc5486a'
  file: src/GaslessUsdt.sol
  line: 198
  has: address signer = ecrecover(digest, v, r, s);
  says: the signature is recovered with ECDSA
  for:
  - evidence-1
  - what
- id: cmp
  source: '0xb8d88407e877f2573cd438874c4b4f8b7bc5486a'
  file: src/GaslessUsdt.sol
  line: 131
  has: if (_recover(digest, signature) != address(this)) revert BadSignature();
  says: the recovered address must be the account itself
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sig1
  source: '0xb8d88407e877f2573cd438874c4b4f8b7bc5486a'
  file: src/GaslessUsdt.sol
  lines:
  - 68
  - 79
  has: _checkSig(structHash, signature);
  says: transfer checks the signature before it moves USDT
  for:
  - evidence-1
  - what
- id: sig2
  source: '0xb8d88407e877f2573cd438874c4b4f8b7bc5486a'
  file: src/GaslessUsdt.sol
  lines:
  - 88
  - 106
  has: _checkSig(structHash, signature);
  says: transferBatch checks the signature before it moves USDT
  for:
  - evidence-1
  - what
- id: gas
  bytecode: '0xb8d88407e877f2573cd438874c4b4f8b7bc5486a'
  has: 60019060a0016020604051602081039080840390855afa
  says: the ecrecover precompile (address 1) is called with all remaining gas
  for:
  - notes
- id: noncevar
  source: '0xb8d88407e877f2573cd438874c4b4f8b7bc5486a'
  file: src/GaslessUsdt.sol
  line: 25
  has: uint256 public nonce;
  says: the intent nonce is the logic's first storage variable (slot 0)
  for:
  - evidence-2
- id: slot0
  storage: '0x010fad2e907d03a0bcec613614ab6b740621f83f'
  slot: '0x0'
  is: '0x0000000000000000000000000000000000000000000000000000000000000004'
  says: 'the account''s intent nonce is 4: four signed transfers ran'
  for:
  - evidence-2
- id: bal
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x010fad2e907d03a0bcec613614ab6b740621f83f'
  is: '508779'
  says: the account holds about 0.51 USDT
  for:
  - evidence-2
  - what
  - whose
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
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-010fad2e, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-42, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: An account delegated by EIP-7702 to GaslessUsdt: transfer and transferBatch send USDT only on
    a signature that recovers to the account itself; no ERC-1271, no other path. As a delegation it keeps working;
    as real code its 0.51 USDT would stay. A migration notice: INFORMATIONAL PQ-20 (was LOW), funds-locked. The
    55 other accounts on this code are not covered. No corrections by the reader; refuter agreed.'
- who: "reader-42"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: deleg shows the 7702 delegation to GaslessUsdt; line 131 requires the recovered signer to be address(this); transfer/transferBatch are the only USDT paths; slot0=4, bal=508779"
  claims: "8a7baf1cf2ca978064ba1afa76d97d06293cba9bdbb5a22bb892da7f0b6d38ee"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Facts and checks re-run on the node: copies is now 55, the accounts on the delegate at block 26,438,999, each read on the node and in its list. Judgment unchanged."
  claims: "e5a3290c17f903e83157ec2f31cdfbdd6692a7bf4f21c9f50b98555873f9c731"
related: []
---

## What happens

This account sends USDT through an EIP-7702 delegation, only on a signature that recovers to the account itself. The delegation keeps working; as real code, its key would recover nothing and it could not send, so its 0.51 USDT would be locked.

## Evidence

- [transfer and transferBatch](https://etherscan.io/address/0xb8d88407e877f2573cd438874c4b4f8b7bc5486a#code) move USDT only when ECDSA recovers the account's own address.
- The [account](https://etherscan.io/address/0x010fad2e907d03a0bcec613614ab6b740621f83f) delegates to this logic, has run 4 signed transfers and holds about 0.51 USDT.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to GaslessUsdt at 0xb8d88407e877f2573cd438874c4b4f8b7bc5486a (verified, not upgradeable). transfer (lines 68-83) and transferBatch (lines 88-112) check the deadline and the stored intent nonce, build an EIP-712 digest over the intent and call _checkSig, which reverts with BadSignature unless _recover returns address(this), the account itself (line 131). _recover (lines 184-201) requires 65 bytes, a low s and v of 27 or 28, calls ecrecover and rejects the zero address. Only then does it bump the nonce and call USDT.transfer from the account, then pay the relayer's fee in USDT through the FeeRegistry. USDT() returns 0xdac17f95...1ec7. The logic keeps only the intent nonce in storage (slot 0, 4 at the block, so four signed transfers ran); there is no owner, stored key or ERC-1271 path. As a delegation the account keeps recovering under EIP-8151. As real code its own address would recover nothing, both signed functions would revert, and EIP-3607 stops an account with code from sending transactions, so its 0.508779 USDT would stay.

### Checks

- Header facts: this address alone, at block 26,438,999; 55 accounts delegate to this code.
- Ruled out: an ERC-1271 or second-key path: the source has no isValidSignature and no call to a signer; the only comparison is with address(this) (line 131).
- Ruled out: a direct path that survives migration: both functions that move USDT require the signature; the only other entry is receive() (line 203). The account's own transactions stop under EIP-3607 once it has real code.
- Ruled out: breaks by itself: the precompile call forwards all remaining gas (bytecode PUSH1 1 ... GAS STATICCALL) and the dossier lists no replays for this code, so nothing is shown to fail under the change with nobody migrating.
- Ruled out: an unused address: the account holds 0.508779 USDT and its stored intent nonce is 4; the dossier records no call to it in the 90 days to the block, so the card does not call it recently active.
- Ruled out: other copies: the study counts 55 more addresses running this code; this card covers this account only, with its own state.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: copies 56 -> 55, every account on the delegate at block 26,438,999 (#3670).
