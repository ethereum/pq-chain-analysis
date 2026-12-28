---
id: contract-d02198b4-fixed-signer
format: 2
title: Cross-chain sender loses new transfers if its manager moves to real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, bridge users lose the transfer and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd02198b4db929d5c7d1aed4824eea6219a84c8ed'
  code: bytecode
  code_url: https://etherscan.io/address/0xd02198b4db929d5c7d1aed4824eea6219a84c8ed#code
  copies: 1
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Deploy a replacement with another manager key before the manager account moves to real code; this contract
  sets its managers only at setup.
evidence_level: bytecode
checks:
- id: recover
  bytecode: '0xd02198b4db929d5c7d1aed4824eea6219a84c8ed'
  has: 60019060a0016020604051602081039080840390855afa15
  says: the code calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: manager
  bytecode: '0xd02198b4db929d5c7d1aed4824eea6219a84c8ed'
  has: 5369676e6572206973206e6f742061206d616e61676572
  says: the code reverts with 'Signer is not a manager' when the recovered signer is not a manager
  for:
  - evidence-1
  - justification
  - what
- id: auth-fail
  bytecode: '0xd02198b4db929d5c7d1aed4824eea6219a84c8ed'
  has: 417574686f72697a6174696f6e2065787069726564
  says: the authorization carries an expiry block checked by the send ('Authorization expired')
  for:
  - what
- id: managers
  storage: '0xd02198b4db929d5c7d1aed4824eea6219a84c8ed'
  slot: '0x2'
  is: 1
  says: the manager list holds one address
  for:
  - action
  - justification
  - what
- id: manager-key
  storage: '0xd02198b4db929d5c7d1aed4824eea6219a84c8ed'
  slot: '0x405787fa12a823e0f2b7631cc41b3ba8828b3321ca811111fa75cd3aa3bb5ace'
  is: '0xa69334468887c12150d99e66b312994802e99530'
  says: the one manager is 0xa69334468887c12150d99e66b312994802e99530
  for:
  - notes
- id: manager-eoa
  code: '0xa69334468887c12150d99e66b312994802e99530'
  is: empty
  says: the manager account has no code at the block
  for:
  - what
- id: manager-live
  nonce: '0xa69334468887c12150d99e66b312994802e99530'
  min: 1
  says: the manager account has sent transactions
  for:
  - what
- id: init-done
  storage: '0xd02198b4db929d5c7d1aed4824eea6219a84c8ed'
  slot: '0x6'
  is: 1
  says: setup has run, so the setup function that writes the manager list now reverts with 'contract initialized'
  for:
  - action
  - justification
- id: no-proxy
  storage: '0xd02198b4db929d5c7d1aed4824eea6219a84c8ed'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - action
- id: no-upgrade
  selector: '0xd02198b4db929d5c7d1aed4824eea6219a84c8ed'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgradeTo function
  for:
  - notes
- id: no-1271
  selector: '0xd02198b4db929d5c7d1aed4824eea6219a84c8ed'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code does not ask a signer through ERC-1271
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xd02198b4db929d5c7d1aed4824eea6219a84c8ed'
  is: 0
  says: the contract holds no ETH
  for:
  - what
- id: "who-sends"
  call: "0xd02198b4db929d5c7d1aed4824eea6219a84c8ed"
  data: "0x77e676d0000000000000000000000000a69334468887c12150d99e66b312994802e99530000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000001e00000000000000000000000000000000000000000000000000000000000000220000000000000000000000000000000000000000000000000000000000000002a00000000000000000000000000000000000000000000000000000000000002800000000000000000000000000000000000000000000000000000000000000380000000000000000000000000000000000000000000000000000000000000048000000000000000000000000000000000000000000000000000000000000004c000000000000000000000000000000000000000000000000000000000000000224158453872784d6d3463524359516a47376e3146524137626e6762506963446a35550000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004313030310000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000043130303000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002241584e4c4c36486f6d4757726b364b7364434a45694643626b754b627844384e617800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000003b9aca0000000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002a3078324538463934423966333743463344353644643545394665383961323434334263303744624439320000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000017f5304000000000000000000000000000000000000000000000000000000000000004152c1a2048960bc5361ec348cfc6b0a9257cd74def0f90ea10a66a7d4b3259a15721aae8697c870c265f3bbbd211aeb623b5261474c09193fec6fe7c77a9a34361c00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001743726f73732d636861696e207472616e73616374696f6e0000000000000000000000000000000000000000000000000000000000000000000000000000000005312e302e30000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts_with: "srcAddress != sender"
  says: "a real transfer sent again by another account is refused: each user sends its own, with the manager's signature"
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
  rating: CRITICAL
  pattern: PQ-15
reviews:
- who: r-d02198b4, the row's refuter
  date: 2026-12-08
  by: ai-assisted
  verdict: refuted
  note: 'disagree: justification: the card never says the contract is dormant (no transactions in 90 days, $0 held,
    crossTxNo counter at 1); a restartable dormant contract''s notice must say so (the card was edited after this
    answer)'
- who: reader-10, the reader who settled the row (also its author)
  date: 2026-12-08
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Unverified cross-chain sender: a user starts a transfer only with an authorization that one manager
    signed, recovered once in the same call (no later re-check, so not PQ-15). The one manager is a plain account
    set at setup; the setup function now reverts (''contract initialized'') and nothing else writes the list, no
    proxy or upgrade. Moved from PQ-15 CRITICAL to PQ-17 fixed-signer, INFORMATIONAL (breaks only if the manager
    migrates), a candidate on bytecode evidence. The refuter agreed with every part but objected that the card did
    not state the contract''s state; I added a sentence with its ETH balance (none) and the manager key''s use (nonce
    at least 1), checked, and resubmitted. Activity (no call in 90 days) shows in the header.'
- who: "reader-10"
  date: 2026-12-08
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check holds at the block: ecrecover against a one-entry manager list (slot 2), manager 0xa693\u20269530 has no code (nonce 9), setup done (slot 6), no proxy/upgrade, no ERC-1271."
  claims: "049f97df0efcf6835000f1542c28741fc500400fac6247bd8f0c4e7fecdc02a9"
- who: "skylenet:T-01a2bc68-3b36-7624-afa5-d343a0a58ce7, DeepSeek"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: send 0x77e676d0 recovers ecrecover and requires signer in manager array set only by setup (slot2, init flag 1), no proxy/upgrade/1271; manager EOA no code; users lose, unfixed third-party"
  claims: "977be160e18ef9fd1a75f829f5bbc47433373dc4084de3abd195027c148ba991"
related: []
---

## What happens

A user starts a cross-chain transfer only with an authorization signed by a manager, checked with ECDSA. The one manager is an account without code; if it takes real code, new transfers are refused. Bridge users cannot make it vouch. It holds no ETH, and the manager's key has sent transactions.

## Evidence

- The [bytecode](https://etherscan.io/address/0xd02198b4db929d5c7d1aed4824eea6219a84c8ed#code) recovers the authorization's signer and reverts with "Signer is not a manager" when it is not in the list.

## Reviewer notes

### Mechanism

Selector 0x77e676d0 (the user's send) calls the auth check at 0x2a21: an empty authorization returns false and the send reverts with 'Authorization verification failed'. Otherwise the authorization decodes (as selector 0x06782d2e shows) into (signature, nonce, expiry block); the nonce must equal the stored per-sender count plus one ('Invalid auth code', mapping slot 4) and the expiry must not be passed ('Authorization expired'). The digest is keccak of address(this), the sender, the nonce and the expiry; the only STATICCALL (pc 0x4969) sends it to precompile 0x01 with all remaining gas, and routine 0x459e looks the recovered address up in the manager array at slot 2, reverting with 'Signer is not a manager'. Slot 2 is written only by the setup function (selector 0x5f92c3a8, guarded by the 'contract initialized' flag in slot 6, set to 1); every other SSTORE in the code writes the fee (slot 8), nonces (slot 4), the counter (slot 5), the gateway map or the transfer records. The three DELEGATECALLs go to the constant 0x9e3e806e6748f8703f84e5d7733d02875bcff8f1 (selector 0x7e4115ba), whose code has no SSTORE, CALL or DELEGATECALL. Amended text: bridge users need the key's signature and lose the transfer when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: the row's claim (a signature checked again after another party relied on it): the authorization is checked once, in the same call that starts the transfer; the settlement and refund paths check the caller (gateway or manager), not a signature.
- Ruled out: a fixed gas amount: the recovery forwards all remaining gas (GAS before STATICCALL at pc 0x4968).
- Ruled out: an ERC-1271 path: neither 0x1626ba7e nor 0x20c13b0b is in the code, and the recovery is the only STATICCALL.
- Ruled out: a proxy or upgrade: the EIP-1967 slot is empty, no upgradeTo selector, and the delegate-call target is a fixed library with no storage writes.
- Ruled out: a key already unusable: the manager 0xa69334468887c12150d99e66b312994802e99530 has no code and has sent transactions (nonce 9).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-08: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
