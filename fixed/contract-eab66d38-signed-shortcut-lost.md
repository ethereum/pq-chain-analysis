---
id: contract-eab66d38-signed-shortcut-lost
format: 2
title: LETH holders lose signed transfers once their accounts take real code
status: candidate
severity: INFORMATIONAL
justification: A holder that moves its account to real code loses only the signed requests; direct calls still move
  its tokens.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xeab66d38a22a00c704fd8d2832c26145c95f823b'
  code: bytecode
  code_url: https://etherscan.io/address/0xeab66d38a22a00c704fd8d2832c26145c95f823b#code
  copies: 2
  family: b224fd6fe8fcea0de3d5368e919bdfb2
  upgradeable: 'no'
  admin: '0x7136930c8e993909d994541704ac3b14eba5a458'
value:
  usd: 2790
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: 'Holders: move or withdraw LETH by direct call before moving an account to real code; an EIP-7702 delegation
  keeps working.'
evidence_level: bytecode
checks:
- id: recover
  bytecode: '0xeab66d38a22a00c704fd8d2832c26145c95f823b'
  has: 60019260fc808401939192601f1981019281900390910190855afa
  says: the signed-request routine calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - action
  - evidence-1
  - justification
  - what
- id: signed-acts
  bytecode: '0xeab66d38a22a00c704fd8d2832c26145c95f823b'
  has: 611126818484611bf856
  says: provable_transfer moves tokens from the recovered signer to the recipient
  for:
  - evidence-1
- id: zero-signer
  bytecode: '0xeab66d38a22a00c704fd8d2832c26145c95f823b'
  has: 696e76616c6964207472616e73666572207369676e65722061646472657373
  says: a request whose recovery returns no address reverts with 'invalid transfer signer address'
  for:
  - what
- id: no-1271
  selector: '0xeab66d38a22a00c704fd8d2832c26145c95f823b'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer contract through ERC-1271
  for:
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  selector: '0xeab66d38a22a00c704fd8d2832c26145c95f823b'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: nor through the legacy ERC-1271 interface
  for:
  - evidence-1
- id: sig-transfer
  selector: '0xeab66d38a22a00c704fd8d2832c26145c95f823b'
  fn: provable_transfer(bytes32[3],uint8,address,uint256)
  says: the signed transfer function is in the code
  for:
  - what
- id: sig-approve
  bytecode: '0xeab66d38a22a00c704fd8d2832c26145c95f823b'
  has: 611126818484611a6356
  says: provable_approve sets an allowance for the recovered signer
  for:
  - what
- id: sig-withdraw
  storage: '0xeab66d38a22a00c704fd8d2832c26145c95f823b'
  slot: '0xa'
  is: '0x000000000000000000000000000000002e1a7d4db6b55f25a9059cbb095ea7b3'
  says: the selectors signed into requests include approve, transfer and withdraw (0x2e1a7d4d)
  for:
  - what
- id: relay
  call: '0xeab66d38a22a00c704fd8d2832c26145c95f823b'
  data: '0x2641fea329e45d96d3e67daf8610de27596d372f26ecd05b134388f27931d95aefec954634470ee61498bcbc8dd846085d0ad52961b340f7b3cc5e514dc2e347fc949860727fb8e0258db3c9afba453e731aa7bb82332c745dbb9701a6763f38b6f4d576000000000000000000000000000000000000000000000000000000000000001b000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000'
  is: 0x
  says: a fresh ECDSA-signed zero transfer, submitted by an address other than the signer, executes at the block
  for:
  - what
- id: direct-transfer
  bytecode: '0xeab66d38a22a00c704fd8d2832c26145c95f823b'
  has: 61167b338686610e3c56
  says: transfer moves tokens of the caller (msg.sender) without a signature
  for:
  - action
  - justification
  - what
- id: direct-approve
  bytecode: '0xeab66d38a22a00c704fd8d2832c26145c95f823b'
  has: 610d73338686611a6356
  says: approve sets the caller's allowance without a signature
  for:
  - justification
  - what
- id: direct-withdraw
  bytecode: '0xeab66d38a22a00c704fd8d2832c26145c95f823b'
  has: 6111443382611f8656
  says: withdraw burns and pays the caller without a signature
  for:
  - action
  - what
- id: stipend
  bytecode: '0xeab66d38a22a00c704fd8d2832c26145c95f823b'
  has: 6108fc029083906000818181858888f1
  says: the withdrawal pays ETH with a transfer that forwards only the 2,300-gas stipend
  for:
  - evidence-3
  - what
- id: example-tx
  tx: '0xd97c32d900125355dcc29c1b606d3ee4152718ebe717c644ed9dd768dabcde46'
  to: '0xeab66d38a22a00c704fd8d2832c26145c95f823b'
  ok: true
  says: a relayer's provable_approve call carrying a holder's signature succeeded
  for:
  - evidence-2
- id: supply
  call: '0xeab66d38a22a00c704fd8d2832c26145c95f823b'
  fn: totalSupply()(uint256)
  is: 1546144306256574332
  says: the tokens outstanding equal the ETH the contract holds
  for:
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xeab66d38a22a00c704fd8d2832c26145c95f823b'
  is: 1546144306256574332
  says: the contract holds 1.546 ETH
  for:
  - whose
- id: owner-balance
  call: '0xeab66d38a22a00c704fd8d2832c26145c95f823b'
  fn: balanceOf(address)(uint256)
  args:
  - '0x7136930c8e993909d994541704ac3b14eba5a458'
  is: 0
  says: the owner holds no LETH, so the ETH backs depositors' tokens
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-eab66d38, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-30, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Wrapped Level01 Ether (LETH, unverified): relayed transfers, approvals and withdrawals recover
    the holder''s ECDSA signature; direct transfer and approve work for a holder with code, so only the relayed
    paths are lost: migration notice, INFORMATIONAL (PQ-19), down from the study''s LOW. The 1.546 ETH held backs
    the supply. Bytecode evidence plus a signed call, a candidate; the refuter agreed. Reader: no correction.'
- who: "reader-30"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Signed routine recovers via precompile and moves the signer's tokens; no ERC-1271; direct transfer/approve/withdraw use msg.sender; tx 0xd97c32 is provable_approve sent by a non-signer relayer."
  claims: "717ead587dc93b00f783c3949d31ef26555da6e55ab4d27f0fc5a1b311fe52ad"
related: []
---

## What happens

This wrapped-ether token lets holders transfer, approve and withdraw by direct call, or through a request they sign with ECDSA that anyone can relay. A holder whose account takes real code loses the signed requests, and gets withdrawn ETH only if its code accepts a 2,300-gas transfer.

## Evidence

- The [contract's code](https://etherscan.io/address/0xeab66d38a22a00c704fd8d2832c26145c95f823b#code) recovers the signer of a request with ECDSA and moves that signer's tokens; it has no ERC-1271 path.
- A [relayed transaction](https://etherscan.io/tx/0xd97c32d900125355dcc29c1b606d3ee4152718ebe717c644ed9dd768dabcde46) carried a holder's signed approval and succeeded.
- [Withdrawals](https://etherscan.io/address/0xeab66d38a22a00c704fd8d2832c26145c95f823b#code) pay the holder with a 2,300-gas transfer.

## Reviewer notes

### Mechanism

Unverified Solidity 0.5.16 code. provable_transfer (0x2641fea3), provable_approve (0xd42e6bd2) and a signed withdraw (0x99616f18) take (hash, r, s), v, to, amount. A shared routine requires to to be non-zero, recovers the signer of the Ethereum-signed-message form of hash with a staticcall to precompile 1 forwarding all gas, rebuilds keccak(selector stored in slot 0xa, to, amount, this, nonce[signer]+1) and returns zero when it differs from hash or was already used. Transfer and approve revert on a zero signer ('invalid transfer/approve signer address'); the withdraw path reverts in its zero-address check. On success the routine's result is used as the holder: _transfer(signer, to, amount), _approve(signer, to, amount) or burn and pay the signer, and the nonce is bumped. There is no caller check, so anyone relays. Direct transfer, approve, transferFrom and withdraw act for msg.sender. Withdraw burns and pays msg.sender with address.transfer (2,300-gas stipend). The only gate besides balances is an owner-managed blacklist (isWhitelisted is 'not blacklisted'). Under EIP-8151 a holder with real code recovers nothing, so its signed requests revert; it can still transfer LETH directly to another account and withdraw there.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path: neither the final (0x1626ba7e) nor the legacy (0x20c13b0b) selector is in the code.
- Ruled out: a fixed gas amount: the staticcall to the precompile forwards all gas (GAS before STATICCALL), so nothing breaks with nobody migrating.
- Ruled out: funds locked by the 2,300-gas withdrawal: a holder with real code can still transfer LETH by direct call to another account and withdraw from there.
- Ruled out: a closed path: there is no pause; a fresh ECDSA signature for a zero transfer, relayed from another address, executes at the block.
- Ruled out: a proxy: the code has no delegatecall and the tool reads it as not upgradeable.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
