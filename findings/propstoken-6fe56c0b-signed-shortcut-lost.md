---
id: propstoken-6fe56c0b-signed-shortcut-lost
format: 2
title: PROPS holders whose accounts take real code lose pre-signed transfers
status: confirmed
severity: INFORMATIONAL
justification: Only the signed shortcut stops for a holder with real code; direct transfer and approve keep working.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6fe56c0bcdd471359019fcbc48863d6c3e9d4f41'
  name: PropsToken
  code: verified
  code_url: https://etherscan.io/address/0xf8146b5796135faa7929a5c0e91fd4bfcc01ab9e#code
  proxy_of: '0xf8146b5796135faa7929a5c0e91fd4bfcc01ab9e'
  copies: 2
  family: b671d2939b503957ce73900cd63ad451
  upgradeable: 'yes'
  admin: '0xce15b0f07775d192575e76724077423e4722f1b2'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 19
impact: liveness
action: Tell PROPS holders that pre-signed transfers and approvals stop once their account takes real code; direct
  calls still work.
evidence_level: source
checks:
- id: impl
  storage: '0x6fe56c0bcdd471359019fcbc48863d6c3e9d4f41'
  slot: '0x7050c9e0f4ca769c69bd3a8ef740bc37934f8e2c036e5a723fd8ee048ed3f8c3'
  is: '0xf8146b5796135faa7929a5c0e91fd4bfcc01ab9e'
  says: the proxy's implementation slot points at the PropsToken code
  for:
  - proxy_of
  - upgradeable
  - what
- id: admin-slot
  storage: '0x6fe56c0bcdd471359019fcbc48863d6c3e9d4f41'
  slot: '0x10d6a54a4754c8869d6886b5f5d7fbfa5b4522237ea5c60d11bc4e7a1ff9390b'
  is: '0xce15b0f07775d192575e76724077423e4722f1b2'
  says: the proxy's admin slot holds 0xce15...f1b2, which can call upgradeTo
  for:
  - admin
  - upgradeable
- id: admin-code
  code: '0xce15b0f07775d192575e76724077423e4722f1b2'
  is: contract
  says: the admin is a deployed contract, not a zero or dead address
  for:
  - admin
  - upgradeable
- id: props-contract
  source: '0xf8146b5796135faa7929a5c0e91fd4bfcc01ab9e'
  file: PropsToken.sol
  line: 2109
  has: contract PropsToken is Initializable, ERC20Detailed, ERC865Token, PropsTimeBasedTransfers, PropsRewards
  says: the implementation is PropsToken and inherits the ERC-865 pre-signed calls
  for:
  - name
- id: token-name
  call: '0x6fe56c0bcdd471359019fcbc48863d6c3e9d4f41'
  fn: name()(string)
  is: Props Token
  says: the proxy answers as the Props Token
  for:
  - name
- id: ecrecover
  source: '0xf8146b5796135faa7929a5c0e91fd4bfcc01ab9e'
  file: PropsToken.sol
  line: 560
  has: return ecrecover(hash, v, r, s);
  says: the ECDSA library recovers with plain ecrecover and asks the signer nothing else
  for:
  - what
- id: recover-from
  source: '0xf8146b5796135faa7929a5c0e91fd4bfcc01ab9e'
  file: PropsToken.sol
  lines:
  - 691
  - 692
  has: address from = ECDSA.recover(hashedParams, _signature);
  says: transferPreSigned takes the holder as the address recovered from the signature and refuses address(0)
  for:
  - action
  - evidence-1
  - justification
  - what
- id: moves-holder
  source: '0xf8146b5796135faa7929a5c0e91fd4bfcc01ab9e'
  file: PropsToken.sol
  lines:
  - 696
  - 697
  has: _transfer(from, _to, _value);
  says: transferPreSigned moves the recovered holder's own balance and pays the relayer's fee from it
  for:
  - evidence-1
  - what
  - whose
- id: sel-transfer-presigned
  selector: '0xf8146b5796135faa7929a5c0e91fd4bfcc01ab9e'
  fn: transferPreSigned(bytes,address,uint256,uint256,uint256)
  says: the running code exposes transferPreSigned
  for:
  - what
- id: no-1271
  bytecode: '0xf8146b5796135faa7929a5c0e91fd4bfcc01ab9e'
  has: 1626ba7e
  absent: true
  says: the code never asks ERC-1271 isValidSignature(bytes32,bytes)
  for:
  - what
- id: no-1271-legacy
  bytecode: '0xf8146b5796135faa7929a5c0e91fd4bfcc01ab9e'
  has: 20c13b0b
  absent: true
  says: the code never asks the legacy isValidSignature(bytes,bytes)
  for:
  - what
- id: transfer
  source: '0xf8146b5796135faa7929a5c0e91fd4bfcc01ab9e'
  file: PropsToken.sol
  lines:
  - 278
  - 279
  has: _transfer(msg.sender, to, value);
  says: transfer moves the caller's own balance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: approve
  source: '0xf8146b5796135faa7929a5c0e91fd4bfcc01ab9e'
  file: PropsToken.sol
  lines:
  - 292
  - 293
  has: _approve(msg.sender, spender, value);
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-6fe56c0b, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-77, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: PQ-17 to PQ-19 INFORMATIONAL: PropsToken pre-signed transfers/approvals recover the holder with
    ecrecover; direct transfer/approve remain; the controller is checked as msg.sender, not by signature; refuter
    agrees'
- who: "reader-77"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: PROPS holders whose accounts take real code lose pre-signed transfers: all 13 checks hold on the node; the signer comparison and its remaining path are read from the cited code; no other card covers t"
  claims: "e33700d99886816352b15fb5d78cc5b1fa1cf14c210ca267db1fe629acbec9b8"
related: []
---

## What happens

The Props token lets a relayer move or approve a holder's PROPS with the holder's ECDSA signature, for a fee in PROPS. A holder whose account takes real code can no longer use these signed calls; an EIP-7702 delegation keeps working, and direct transfer and approve stay open.

## Evidence

- [transferPreSigned](https://etherscan.io/address/0xf8146b5796135faa7929a5c0e91fd4bfcc01ab9e#code) recovers the holder from the signature with ECDSA and moves that holder's tokens.
- [transfer and approve](https://etherscan.io/address/0xf8146b5796135faa7929a5c0e91fd4bfcc01ab9e#code) act for the caller with no signature.

## Reviewer notes

### Mechanism

The address is a ZeppelinOS AdminUpgradeabilityProxy; its implementation slot (0x7050c9e0...) holds 0xf8146b57...9ab9e, which runs PropsToken (ERC20Detailed, ERC865Token, PropsRewards). ERC865Token's transferPreSigned, approvePreSigned, increaseAllowancePreSigned and decreaseAllowancePreSigned hash the call's parameters, recover `from` with the ECDSA library (plain ecrecover, line 560), refuse address(0) and a used hash, then move or approve `from`'s own balance and pay the relayer `_fee` from it (lines 678-801). transferFromPreSigned recovers the spender and spends its allowance (lines 816-843). No guard other than the used-hash map and the balances: no pause, no window, so the path is live at the block. Under EIP-8151 the recovery returns nothing for an account with real code, so these calls revert for that holder; transfer() and approve() (lines 278-295) act for msg.sender and stay open.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: the row's root issue (a stored key that a function can replace): the only stored key is the rewards controller, which acts by msg.sender (onlyController, updateController) and is never compared with a recovered address; the only recoveries are the ERC-865 pre-signed calls, which recover the holder or spender named by the signature.
- Ruled out: an ERC-1271 path for holders with code: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the implementation's code.
- Ruled out: a break with nobody migrating: the dossier lists no replay, and the recovery gets all forwarded gas from Solidity's ecrecover; the latest traced transactions (transfer, approve, a relayed exec) made no recovery here.
- Ruled out: the other address with this code (family of 2) is not this card's subject; this address is in use (19 transactions in 90 days).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
