---
id: caller-60f25ac5-signed-shortcut-lost
format: 2
title: A user whose account takes real code loses Caller's signed calls
status: confirmed
severity: INFORMATIONAL
justification: Gasless and relayed calls stop for that user; the same call still goes through directly, so nothing
  is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x60f25ac5f289dc7f640f948521d486c964a248e5'
  name: Caller
  code: verified
  code_url: https://etherscan.io/address/0x60f25ac5f289dc7f640f948521d486c964a248e5#code
  copies: 2
  family: 39c3c08bb5110f455fc06b4657f9dff2
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 218
impact: liveness
action: Authorize a relayer with authorize, or use callBatched, before your account takes real code.
evidence_level: source
checks:
- id: message
  source: '0x60f25ac5f289dc7f640f948521d486c964a248e5'
  file: src/Caller.sol
  lines:
  - 214
  - 218
  has: callSignedTypeHash, sender, target, keccak256(data), msg.value, currNonce, deadline
  says: the signed message names the target, data, value, nonce and deadline
  for:
  - evidence-1
  - what
- id: recover
  source: '0x60f25ac5f289dc7f640f948521d486c964a248e5'
  file: src/Caller.sol
  line: 219
  has: address signer = ECDSA.recover(_hashTypedDataV4(executeHash), r, sv);
  says: the signer is recovered with ECDSA, so the key is the account's own
  for:
  - evidence-1
  - justification
  - what
- id: sender
  source: '0x60f25ac5f289dc7f640f948521d486c964a248e5'
  file: src/Caller.sol
  line: 220
  has: require(signer == sender, "Invalid signature");
  says: the recovered address must be the sender named in the call
  for:
  - evidence-1
  - what
- id: direct
  source: '0x60f25ac5f289dc7f640f948521d486c964a248e5'
  file: src/Caller.sol
  lines:
  - 245
  - 254
  has: returnData[i] = _call(sender, call.target, call.data, call.value);
  says: callBatched makes the calls for whoever calls it, with no signature
  for:
  - evidence-2
  - justification
  - what
- id: append
  source: '0x60f25ac5f289dc7f640f948521d486c964a248e5'
  file: src/Caller.sol
  line: 282
  has: return Address.functionCallWithValue(target, bytes.concat(data, bytes20(sender)), value);
  says: both paths append the sender address to the calldata, as ERC-2771
  for:
  - evidence-2
- id: state
  source: '0x60f25ac5f289dc7f640f948521d486c964a248e5'
  file: src/Caller.sol
  lines:
  - 90
  - 92
  has: mapping(address sender => uint256) public nonce;
  says: per sender the contract stores an authorised set and a nonce, no signer key
  for:
  - notes
- id: authorize
  source: '0x60f25ac5f289dc7f640f948521d486c964a248e5'
  file: src/Caller.sol
  lines:
  - 136
  - 140
  has: require(_getAuthorizedSet(sender).add(user), "Address already is authorized");
  says: authorize lets the sender add an address that may call for it
  for:
  - action
- id: relay
  source: '0x60f25ac5f289dc7f640f948521d486c964a248e5'
  file: src/Caller.sol
  lines:
  - 186
  - 189
  has: require(isAuthorized(sender, authorized), "Not authorized");
  says: callAs lets an authorised address call for the sender with no signature
  for:
  - action
- id: live
  call: '0x60f25ac5f289dc7f640f948521d486c964a248e5'
  fn: callSigned(address,address,bytes,uint256,bytes32,bytes32)(bytes)
  args:
  - '0x86ecb3a3a2912d324bf93d23fa90456e0ee5cc85'
  - '0x60f25ac5f289dc7f640f948521d486c964a248e5'
  - '0xe6a4b350'
  - 2000000000
  - '0xf07fa18ce820b4c19fb65c112631d02e941f510c34d6811ffd6f8cdbd959ddd4'
  - '0x618d41c9e12a6e75487d91a486ffa83aa47739c63e37594bb2210fa30671dc83'
  is: '0x000000000000000000000000000000000000000000000000000000003b9aca00'
  says: a fresh key's signature is accepted and the call it authorised returns 1000000000
  for:
  - what
- id: wrong-signer
  call: '0x60f25ac5f289dc7f640f948521d486c964a248e5'
  fn: callSigned(address,address,bytes,uint256,bytes32,bytes32)
  args:
  - '0x86ecb3a3a2912d324bf93d23fa90456e0ee5cc85'
  - '0x60f25ac5f289dc7f640f948521d486c964a248e5'
  - '0xe6a4b350'
  - 2000000000
  - '0x803d689b6d0095591d8f7f094a3d592ff7083a3757cfcc2de20aa29b54b9e03e'
  - '0xcd7f442b46a2f533e37ef217cdbfe706f0bff284baa208f15ae8423dafcf36f1'
  reverts_with: Invalid signature
  says: the same message signed by another key reverts with Invalid signature
  for:
  - what
- id: same-call
  call: '0x60f25ac5f289dc7f640f948521d486c964a248e5'
  fn: callBatched((address,bytes,uint256)[])(bytes[])
  args:
  - - - '0x60f25ac5f289dc7f640f948521d486c964a248e5'
      - '0xe6a4b350'
      - 0
  from: '0x86ecb3a3a2912d324bf93d23fa90456e0ee5cc85'
  is:
  - '0x000000000000000000000000000000000000000000000000000000003b9aca00'
  says: the same call made directly by the sender, with no signature, returns 1000000000
  for:
  - what
- id: fresh
  nonce: '0x86ecb3a3a2912d324bf93d23fa90456e0ee5cc85'
  is: 0
  says: the signing address has sent no transaction
  for:
  - notes
- id: in-use
  tx: '0xeb6136f24aaaeefba2c81b5d507d0f903550ab3f29dbf85d65be47989e2242b2'
  to: '0x60f25ac5f289dc7f640f948521d486c964a248e5'
  ok: true
  says: a transaction sent to this address succeeded, so it is in use
  for:
  - evidence-3
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x60f25ac5f289dc7f640f948521d486c964a248e5'
  is: 0
  says: the address holds no ETH at the block
  for:
  - notes
- id: no-1271
  bytecode: '0x60f25ac5f289dc7f640f948521d486c964a248e5'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0x60f25ac5f289dc7f640f948521d486c964a248e5'
  has: 630b135d3f60e11b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-60f25ac5, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: 'agree: what-5: its ''only the signed path'' names recover/direct but no check shows the absence of a second
    signature path; add a bytecode check that the ERC-1271 selector 0x1626ba7e (and legacy 0x630b135d3f60e11b) is
    absent and name it in what-5, as ruled_out already claims.; what: the shown text says ''real code'' but never
    that an EIP-7702 delegation keeps working, which AUTHOR.md asks for where a reader could worry; the mechanism
    has it, the card does not.; fresh: its says ''so it signed with its first  (the card was edited after this answer)'
- who: reader-63, the reader who settled the row (also its author)
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: PQ-19, INFORMATIONAL: Caller executes a call for a user who signed a message naming target, data,
    value and nonce; callSigned recovers the signer with ECDSA (Caller.sol 219) and requires it to equal the sender
    argument (220), so the key is the user''s own and no function replaces it. The same call goes through directly
    by callBatched (245-254), which makes the calls for whoever calls it with no signature, so a user whose account
    takes real code loses only the signed path. The path is live at the block: a fresh code-free key''s callSigned
    returned 1e9 and callBatched from that address returned the same, while another key over the same message reverts
    Invalid signature. Neither ERC-1271 selector is in the 7,313-byte code. The address is in use (a real callBatched
    transaction, 218 calls in 90 days) and holds no ETH. The code is verified, so the card is confirmed on source
    evidence. The refuter agreed and asked for three improvements, all applied: two bytecode checks now show both
    ERC-1271 selectors absent and are attached to the sentence about the only signed path; the reader-facing sentence
    now says an EIP-7702 delegation keeps working; and the fresh check no longer claims the first nonce from the
    account transaction count. The study''s record has no replay for this family, so the EIP-8151 effect rests on
    the source.'
- who: "reader-63"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: callSigned recovers the signer with ECDSA and requires it to equal the sender argument (Caller.sol 219-220), callBatched makes the same _call for msg.sender with no signature (245-256), a fresh key's signed call returns 1e9 and another key reverts Invalid signature, and neither ERC-1271 selector is in the code."
  claims: "f5cac42fb93ff6650167739f8237248caebda7485f4c9f1cdbfce15dc58301fa"
related: []
---

## What happens

Caller executes a call a user signed for: target, data, value and nonce. Anyone may submit it. The recovered address must be that user. The same call goes through directly by callBatched. A user whose account takes real code loses only the signed path; a 7702 delegation keeps working.

## Evidence

- [Caller.sol, lines 214-220](https://etherscan.io/address/0x60f25ac5f289dc7f640f948521d486c964a248e5#code) recovers the signer of the typed message and requires it to be the sender named in the call.
- [callBatched, lines 245-256](https://etherscan.io/address/0x60f25ac5f289dc7f640f948521d486c964a248e5#code) makes the same call for whoever calls it, with no signature.
- [A transaction](https://etherscan.io/tx/0xeb6136f24aaaeefba2c81b5d507d0f903550ab3f29dbf85d65be47989e2242b2) sent to Caller succeeded: the address is in use.

## Reviewer notes

### Mechanism

callSigned (Caller.sol, lines 203-223) checks the deadline, takes nonce[sender]++, rebuilds the EIP-712 CallSigned struct hash over (sender, target, keccak256(data), msg.value, nonce, deadline), recovers the signer with ECDSA.recover (OpenZeppelin 4.9: ecrecover, and an empty recovery reverts "ECDSA: invalid signature") and requires signer == sender. _call (lines 277-283) then calls target with data ++ bytes20(sender) and the value. The recovered address is the sender argument itself: the contract keeps no signer key of its own (its state is _authorized and nonce, lines 90-92), so no function replaces the key. The same _call is reachable with no signature: callBatched (lines 245-256) uses _msgSender() as the sender, and callAs (lines 181-190) lets an address the sender authorize()d (lines 136-140) do it; the direct path is the account's own call, which under EIP-8141 an account with real code sends as a frame transaction. Under EIP-8151 ecrecover returns nothing for an account with real code, so callSigned reverts for that sender; an EIP-7702 delegation still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: the signed path is closed for good: it is live at block 26,438,999 — a call to callSigned signed by a fresh key (transaction count 0), aimed at the contract itself, returned 1000000000, the value MAX_NONCE_INCREASE returns.
- Ruled out: the direct twin is missing or does something else: callBatched sent from the same fresh address, with no signature, returned the same value, and both paths go through _call, which appends the sender address.
- Ruled out: the signature is not really checked: the same message signed by a different key reverts with "Invalid signature".
- Ruled out: the address is not in use: transaction 0xeb6136f24aaaeefba2c81b5d507d0f903550ab3f29dbf85d65be47989e2242b2 (input selector 0x299a1d77, callBatched) succeeded at block 26,410,446, and the tool's 90-day read counted 218 calls to it.
- Ruled out: a second path for signers with code (ERC-1271): the only signature check is ECDSA.recover at line 219, which never asks the account for its own signature.
- Ruled out: a fixed or capped gas amount on the way to ecrecover: the recovery is Solidity's built-in, which forwards all gas, and no assembly call with a gas operand appears in the source.
- Ruled out: a replay shows the change: the study's record holds no run for this address (its code family lists none), so the effect of the change rests on the source, not on a replay.
- Ruled out: the contract's own funds are at stake: it holds 0 ETH at the block; other addresses running the same code are their own rows, and this card's facts and state reads are this address's own.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
