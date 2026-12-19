---
id: contract-72cb924a-entry-by-own-signature-only
format: 2
title: Makers whose accounts take real code can no longer place token limit orders
status: candidate
severity: INFORMATIONAL
justification: Token orders need the maker's own ECDSA signature; a maker with real code cannot place them, and
  nothing is locked.
category: migration-notice
pattern: PQ-21
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x72cb924a78b9335d547e6896bbcc6b94744927f6'
  code: decompiled
  code_url: code/0xc6e64e2ba57618c477647b56803a5b63e9d41b82ae7c829822f63f6fb5efff9e.sol
  proxy_of: '0x3b6a7e2cee4d6aad08a18d5ffeef3f17e8c26ce8'
  copies: 3
  family: 5d33839e6105e671abb99017c069180c
  upgradeable: 'yes'
  admin: '0x5fa3422b1b919bab1b0fd31cc2716a90b86f73a1'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 1866
impact: liveness
action: Add an ERC-1271 check for makers with real code, or tell makers their token orders stop filling once their
  account takes real code.
evidence_level: bytecode
checks:
- id: branch
  bytecode: '0x3b6a7e2cee4d6aad08a18d5ffeef3f17e8c26ce8'
  has: 73eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee85036117c957
  says: a fill branches on whether the order sells ETH (0xeeee…), and takes the signature branch at 0x17c9 otherwise
  for:
  - justification
  - what
- id: sigcheck
  bytecode: '0x3b6a7e2cee4d6aad08a18d5ffeef3f17e8c26ce8'
  has: 3691610859565b611a0e56
  says: the token branch decodes the signature, runs the ECDSA check and requires it with the '!signature' revert
  for:
  - evidence-2
  - justification
  - what
- id: ecrecover
  bytecode: '0x3b6a7e2cee4d6aad08a18d5ffeef3f17e8c26ce8'
  has: 7f19457468657265756d205369676e6564204d6573736167653a0a333200000000
  says: the check hashes the order key as an Ethereum Signed Message before recovering it
  for:
  - evidence-2
  - what
- id: no1271
  selector: '0x3b6a7e2cee4d6aad08a18d5ffeef3f17e8c26ce8'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer with code through ERC-1271
  for:
  - action
  - evidence-2
  - what
- id: no1271-legacy
  selector: '0x3b6a7e2cee4d6aad08a18d5ffeef3f17e8c26ce8'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: nor through the legacy ERC-1271 interface
  for:
  - action
  - evidence-2
- id: key
  call: '0x72cb924a78b9335d547e6896bbcc6b94744927f6'
  fn: keyOf(address,address,uint256,address,uint256,uint256)(bytes32)
  args:
  - '0x0a3e7e6d442d294a85943d619e2dd26672f871e7'
  - '0xdac17f958d2ee523a2206206994597c13d831ec7'
  - '0xacda7d00'
  - '0xa314a620827b87a08ec21941ada465066585b5b8'
  - '0xfaee0a3e86ea4ce65f4e'
  - '0x55a2b9ca158010b1000001a1cdfa709a'
  is: '0x63c53ce16cedb944814c2789488b8b75ac63411fd3dbec430870e544c8aa6a84'
  says: the order key of the fill transaction binds the maker as its first field
  for:
  - what
- id: verify-maker
  call: '0x72cb924a78b9335d547e6896bbcc6b94744927f6'
  data: '0x781dc70a000000000000000000000000000000000000000000000000000000000000006063c53ce16cedb944814c2789488b8b75ac63411fd3dbec430870e544c8aa6a840000000000000000000000000a3e7e6d442d294a85943d619e2dd26672f871e7000000000000000000000000000000000000000000000000000000000000004126744d286c5a57c815f94487465f0269e7244907e035d9fc7d5f08720e1388b908bf11ce855088b80ee54526ea8da659f80ecd831da92bbe48517e7b6facfb1e1c00000000000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the contract's own signature check accepts the fill's signature over that key for the maker
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: verify-filler
  call: '0x72cb924a78b9335d547e6896bbcc6b94744927f6'
  data: '0x781dc70a000000000000000000000000000000000000000000000000000000000000006063c53ce16cedb944814c2789488b8b75ac63411fd3dbec430870e544c8aa6a84000000000000000000000000b5a0ff46ef6ff3ca9e058fd2ca86f0dc04adcbee000000000000000000000000000000000000000000000000000000000000004126744d286c5a57c815f94487465f0269e7244907e035d9fc7d5f08720e1388b908bf11ce855088b80ee54526ea8da659f80ecd831da92bbe48517e7b6facfb1e1c00000000000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the same signature does not pass for the filler, so the signer checked is the maker
  for:
  - what
- id: tx
  tx: '0x93a7e44833baf4609b691be9df2acb2775ec47760e676424546920411f781061'
  to: '0x72cb924a78b9335d547e6896bbcc6b94744927f6'
  ok: true
  says: a fulfiller filled the maker's signed USDT order through this address
  for:
  - evidence-1
- id: pull
  logs: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  topics:
  - '0x0000000000000000000000000a3e7e6d442d294a85943d619e2dd26672f871e7'
  - '0x00000000000000000000000072cb924a78b9335d547e6896bbcc6b94744927f6'
  from: 26396473
  to: 26396473
  count: 1
  says: in that fill the USDT moved from the maker's own wallet to this contract
  for:
  - evidence-1
  - justification
  - whose
- id: replay-code
  replay: '0x93a7e44833baf4609b691be9df2acb2775ec47760e676424546920411f781061'
  run: eip8151_signer_code
  ok: false
  says: with real code at the maker the fill reverts under EIP-8151
  for:
  - action
  - evidence-1
  - justification
  - what
- id: replay-deleg
  replay: '0x93a7e44833baf4609b691be9df2acb2775ec47760e676424546920411f781061'
  run: eip8151_signer_delegated
  ok: true
  says: with an EIP-7702 delegation at the maker the fill still succeeds
  for:
  - what
- id: replay-8151
  replay: '0x93a7e44833baf4609b691be9df2acb2775ec47760e676424546920411f781061'
  run: eip8151
  ok: true
  says: under EIP-8151 alone, with nobody migrating, the fill succeeds
  for:
  - notes
- id: deposit
  bytecode: '0x3b6a7e2cee4d6aad08a18d5ffeef3f17e8c26ce8'
  has: 34336114c556
  says: depositEth keys an ETH order by msg.value and msg.sender, with no signature
  for:
  - what
- id: cancel
  bytecode: '0x3b6a7e2cee4d6aad08a18d5ffeef3f17e8c26ce8'
  has: '8633611528'
  says: cancelOrder computes the order key with msg.sender as the maker
  for:
  - notes
- id: maker-code
  code: '0x0a3e7e6d442d294a85943d619e2dd26672f871e7'
  is: empty
  says: the maker of the fill has no code at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r57-72cb924a, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-57, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified limit-order proxy: a token-selling order is filled only on the maker''s own ECDSA
    signature, with no ERC-1271 path (bytecode, and the contract''s verify view 0x781dc70a returns true for the
    maker); ETH orders are entered by depositEth with no signature. Re-rated LOW to INFORMATIONAL, PQ-21: only a
    maker whose account takes real code loses token orders; nothing is locked and the fill still succeeds under
    EIP-8151 with nobody migrating. Bytecode evidence, so the card stays a candidate. Proxy admin owned by a live
    account. Refuter agrees; no corrections.'
- who: "reader-57"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode token branch at 0x17c9 recovers prefixed key, no 1271 selectors; verify view accepts maker, rejects filler; depositEth needs no signature"
  claims: "8188744c7215504ad60794882e36b20ce74ab96f0e72035ab7974bcd6ae42fc4"
related: []
---

## What happens

This limit-order contract fills a token order only if the maker's ECDSA signature over it recovers to the maker. A maker whose account takes real code can no longer place such orders; an EIP-7702 delegation keeps working. ETH orders are placed by a direct deposit and need no signature.

## Evidence

- [A fill](https://etherscan.io/tx/0x93a7e44833baf4609b691be9df2acb2775ec47760e676424546920411f781061) takes USDT from the maker on its signature; with real code at the maker it reverts.
- [Contract code](https://etherscan.io/address/0x72cb924a78b9335d547e6896bbcc6b94744927f6#code): unverified; it recovers the maker with ECDSA and has no ERC-1271 check.

## Reviewer notes

### Mechanism

The proxy runs unverified code at 0x3b6a…ce8. The fill (selector 0xa5fdd7f6, callable only by the owner or a listed fulfiller) computes the order key keyOf(maker, tokenIn, amountIn, tokenOut, minOut, salt). If tokenIn is 0xeeee… (ETH) it releases the deposit recorded for that key from the vault, with no signature. Otherwise (offset 0x17c9) it decodes the signature, hashes the key as an Ethereum Signed Message, recovers it with precompile 1 at all remaining gas, requires a non-zero result equal to the maker, and reverts with '!signature' if not; it then pulls the maker's tokens with transferFrom. The same check is exposed as the view 0x781dc70a(bytes,bytes32,address): with the fill transaction's signature and key it returns true for the maker and false for the filler. depositEth (0x34540829) keys an ETH order by msg.sender and msg.value, and cancelOrder (0x7879de90) keys by msg.sender, so ETH orders are entered and cancelled by direct calls. Token orders have no on-chain entry: the maker signs off chain and keeps the tokens until a fill. Under EIP-8151 a maker with real code recovers to nothing, so its token orders cannot fill; the tokens never left its wallet. The proxy admin can upgrade the code.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the implementation.
- Ruled out: a fixed gas amount: the only recovery passes all remaining gas (PUSH1 1, GAS, STATICCALL).
- Ruled out: a break with nobody migrating: the replay under EIP-8151 alone succeeds.
- Ruled out: a direct path for token orders: no function registers a token order from the caller; only ETH orders are entered by deposit.
- Ruled out: the replay's other signature (inside the swap data) belongs to an RFQ settlement step after the maker's tokens are pulled; the revert with real code at the maker happens at 83,310 gas, before the swap.
- Ruled out: locked funds: token orders pull from the maker's wallet only at fill, and ETH deposits are cancelled by the maker's direct call; the address holds no priced value.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
