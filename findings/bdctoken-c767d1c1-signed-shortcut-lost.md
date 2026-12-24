---
id: bdctoken-c767d1c1-signed-shortcut-lost
format: 2
title: BDC Token holders other than the owner lose signed transfers with real code
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the signer moves to real code; the owner sends and earns nothing, so no-vouch stays."
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc767d1c12c544f4b6268dfc632b59aa1ae1791a0'
  name: BDCToken
  code: verified
  code_url: https://etherscan.io/address/0xc767d1c12c544f4b6268dfc632b59aa1ae1791a0#code
  copies: 1
  upgradeable: 'no'
  admin: '0x6c643992d016d077cf426de39b207304297a3166'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: no-vouch
action: Tell holders that once their account takes real code, signed transfers fail and they must use transfer or
  approve.
evidence_level: source
checks:
- id: recover
  source: '0xc767d1c12c544f4b6268dfc632b59aa1ae1791a0'
  file: BDCToken.sol
  line: 112
  has: address from = recover(_hash, _sig);
  says: ECDSATransfer takes the holder from the recovered signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: move
  source: '0xc767d1c12c544f4b6268dfc632b59aa1ae1791a0'
  file: BDCToken.sol
  line: 114
  has: _transfer(from, _to, _value);
  says: the recovered holder's tokens move to the recipient and the owner is paid nothing
  for:
  - evidence-1
  - justification
  - what
- id: gate
  source: '0xc767d1c12c544f4b6268dfc632b59aa1ae1791a0'
  file: BDCToken.sol
  lines:
  - 100
  - 108
  has: onlyContractOwner()
  says: ECDSATransfer carries the owner-only modifier
  for:
  - evidence-1
  - justification
  - what
- id: gate-body
  source: '0xc767d1c12c544f4b6268dfc632b59aa1ae1791a0'
  file: BDCToken.sol
  lines:
  - 10
  - 13
  has: require(contractOwner == msg.sender);
  says: the modifier refuses every caller except the contract owner
  for:
  - evidence-1
  - justification
  - what
- id: used
  source: '0xc767d1c12c544f4b6268dfc632b59aa1ae1791a0'
  file: BDCToken.sol
  line: 110
  has: require(!alreadyUsed[_sig]);
  says: a signature that was already used is refused
  for:
  - notes
- id: precompile
  source: '0xc767d1c12c544f4b6268dfc632b59aa1ae1791a0'
  file: BDCToken.sol
  line: 252
  has: return ecrecover(hash, v, r, s);
  says: the recovery is a plain ecrecover, with no fixed gas and no ERC-1271 path
  for:
  - evidence-1
  - justification
  - what
- id: debit
  source: '0xc767d1c12c544f4b6268dfc632b59aa1ae1791a0'
  file: BDCToken.sol
  line: 265
  has: balances[_from] = balances[_from].sub(_value);
  says: the tokens are taken from the recovered address's balance
  for:
  - what
- id: sub
  source: '0xc767d1c12c544f4b6268dfc632b59aa1ae1791a0'
  file: BDCToken.sol
  lines:
  - 38
  - 42
  has: require(b <= a);
  says: the debit reverts when the balance is too small
  for:
  - what
- id: nonzero-to
  source: '0xc767d1c12c544f4b6268dfc632b59aa1ae1791a0'
  file: BDCToken.sol
  line: 263
  has: require(_to != address(0));
  says: a transfer cannot credit the zero address
  for:
  - notes
- id: nonzero-mint
  source: '0xc767d1c12c544f4b6268dfc632b59aa1ae1791a0'
  file: BDCToken.sol
  line: 178
  has: require(_account != address(0));
  says: a mint cannot credit the zero address
  for:
  - notes
- id: transfer
  source: '0xc767d1c12c544f4b6268dfc632b59aa1ae1791a0'
  file: BDCToken.sol
  lines:
  - 95
  - 98
  has: _transfer(msg.sender, _to, _value);
  says: a holder moves its own tokens directly, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve
  source: '0xc767d1c12c544f4b6268dfc632b59aa1ae1791a0'
  file: BDCToken.sol
  lines:
  - 130
  - 136
  has: allowed[msg.sender][_spender] = _value;
  says: a holder approves a spender directly, with no signature
  for:
  - action
  - evidence-2
- id: mintfn
  source: '0xc767d1c12c544f4b6268dfc632b59aa1ae1791a0'
  file: BDCToken.sol
  lines:
  - 170
  - 183
  has: balances[_account] = balances[_account].add(_value);
  says: mint, for the owner only, is what creates tokens
  for:
  - evidence-3
  - what
- id: burnfn
  source: '0xc767d1c12c544f4b6268dfc632b59aa1ae1791a0'
  file: BDCToken.sol
  lines:
  - 185
  - 198
  has: balances[_account] = balances[_account].sub(_value);
  says: burn, for the owner only, removes tokens from an account with no signature
  for:
  - notes
- id: handover
  source: '0xc767d1c12c544f4b6268dfc632b59aa1ae1791a0'
  file: BDCToken.sol
  lines:
  - 15
  - 18
  has: contractOwner = _to;
  says: the owner can hand the owner role to another address
  for:
  - admin
- id: owner
  call: '0xc767d1c12c544f4b6268dfc632b59aa1ae1791a0'
  fn: contractOwner()(address)
  args: []
  is: '0x6c643992d016d077cf426de39b207304297a3166'
  says: the contract owner at the block
  for:
  - admin
  - evidence-3
  - what
- id: name
  call: '0xc767d1c12c544f4b6268dfc632b59aa1ae1791a0'
  fn: name()(string)
  args: []
  is: BDC Token
  says: the token's name
  for:
  - what
- id: decimals
  call: '0xc767d1c12c544f4b6268dfc632b59aa1ae1791a0'
  fn: decimals()(uint8)
  args: []
  is: '0'
  says: the token has no decimals, so one unit is one token
  for:
  - evidence-3
- id: owner-code
  code: '0x6c643992d016d077cf426de39b207304297a3166'
  is: empty
  says: the owner's account has no code at the block
  for:
  - notes
- id: signer
  call: '0xc767d1c12c544f4b6268dfc632b59aa1ae1791a0'
  fn: recover(bytes32,bytes)(address)
  args:
  - '0x6ef2fc4cfaf309ec33542bbc0393261ed43f1df2f195a0343a24415a3e85bc77'
  - '0xfa1a9afc38913ca45feb4fe717dc458f4fe4938608ef65b26cdc1b8f7388302911739290edf665c278049c97109daa1502ebcd85534f178e2a3809d4b9e817281b'
  is: '0x8cb952ea68a157e6a6d2436bb5041c352857ab1c'
  says: the token recovers the test signature to the test signer
  for:
  - what
- id: owner-sends
  call: '0xc767d1c12c544f4b6268dfc632b59aa1ae1791a0'
  fn: ECDSATransfer(address,uint256,bytes32,bytes)(bytes32)
  args:
  - '0x000000000000000000000000000000000000dead'
  - '0'
  - '0x6ef2fc4cfaf309ec33542bbc0393261ed43f1df2f195a0343a24415a3e85bc77'
  - '0xfa1a9afc38913ca45feb4fe717dc458f4fe4938608ef65b26cdc1b8f7388302911739290edf665c278049c97109daa1502ebcd85534f178e2a3809d4b9e817281b'
  from: '0x6c643992d016d077cf426de39b207304297a3166'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: at the block a zero-value signed transfer from a test signer passes when the owner sends it
  for:
  - what
- id: signer-sends
  call: '0xc767d1c12c544f4b6268dfc632b59aa1ae1791a0'
  fn: ECDSATransfer(address,uint256,bytes32,bytes)(bytes32)
  args:
  - '0x000000000000000000000000000000000000dead'
  - '0'
  - '0x6ef2fc4cfaf309ec33542bbc0393261ed43f1df2f195a0343a24415a3e85bc77'
  - '0xfa1a9afc38913ca45feb4fe717dc458f4fe4938608ef65b26cdc1b8f7388302911739290edf665c278049c97109daa1502ebcd85534f178e2a3809d4b9e817281b'
  from: '0x8cb952ea68a157e6a6d2436bb5041c352857ab1c'
  reverts: true
  says: the same call sent by the signer itself is refused
  for:
  - what
- id: empty
  call: '0xc767d1c12c544f4b6268dfc632b59aa1ae1791a0'
  fn: ECDSATransfer(address,uint256,bytes32,bytes)(bytes32)
  args:
  - '0x000000000000000000000000000000000000dead'
  - '1'
  - '0x6ef2fc4cfaf309ec33542bbc0393261ed43f1df2f195a0343a24415a3e85bc77'
  - '0xfa1a9afc38913ca45feb4fe717dc458f4fe4938608ef65b26cdc1b8f7388302911739290edf665c278049c97109daa1502ebcd85534f178e2a3809d4b9e817281d'
  from: '0x6c643992d016d077cf426de39b207304297a3166'
  reverts: true
  says: when the recovery returns nothing (here for an invalid v), a signed transfer of one token reverts
  for:
  - justification
  - what
- id: zero-balance
  call: '0xc767d1c12c544f4b6268dfc632b59aa1ae1791a0'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: '0'
  says: the zero address, which an empty recovery yields, holds no tokens
  for:
  - what
- id: direct
  call: '0xc767d1c12c544f4b6268dfc632b59aa1ae1791a0'
  fn: transfer(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dead'
  - '1'
  from: '0x6c643992d016d077cf426de39b207304297a3166'
  is: 'true'
  says: at the block the one holder can transfer directly
  for:
  - what
- id: holdings
  call: '0xc767d1c12c544f4b6268dfc632b59aa1ae1791a0'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6c643992d016d077cf426de39b207304297a3166'
  is: '1000000'
  says: the owner holds 1,000,000 tokens, the whole amount minted here
  for:
  - evidence-3
  - what
- id: deploy
  tx: '0xdffbefb1d3320d633a3c2b7eec5474f67db8912b9f7aa1e3455a0673cb45cc9b'
  ok: true
  says: the owner's transaction number 90 deploys this token
  for:
  - what
- id: n-deploy
  nonce: '0x6c643992d016d077cf426de39b207304297a3166'
  is: 91
  at: 6710945
  says: the owner's count is 91 in the block that deployed this token
  for:
  - what
- id: mint
  tx: '0x5fb71398946177feecdba4c69ad2e14853eff3511611592b01b9d99cba7a995d'
  to: '0xc767d1c12c544f4b6268dfc632b59aa1ae1791a0'
  ok: true
  says: the owner's transaction number 91 mints 1,000,000 tokens to itself
  for:
  - evidence-3
  - what
- id: n-mint
  nonce: '0x6c643992d016d077cf426de39b207304297a3166'
  is: 92
  at: 6710954
  says: the mint is the owner's first transaction after deploying this token
  for:
  - what
- id: n-now
  nonce: '0x6c643992d016d077cf426de39b207304297a3166'
  is: 92
  says: the owner has sent nothing since, so it never sent a signed transfer here
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c767d1c1, the row's refuter
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-205, the reader who settled the row
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: The later BDC Token: a holder''s signed transfer can be sent only by the contract''s owner, holders
    keep transfer and approve: no-vouch. The refuter agreed.'
- who: "reader-205"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks and header facts re-ran ok, no duplicate. The later BDC Token: a holder's signed transfer can be sent only by the contract's owner, holders keep transfer and approve: no-vouch. The refuter agre"
  claims: "67113a202cd5a3ffa435d94a8d9b3783957f40cc9b87fdfc58d6794337a345b6"
- who: "skylenet:T-01a2a622-3998-733d-91fd-31b02d744550, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Breaks only if the signer moves to real code; the owner sends ECDSATransfer and earns nothing, so no-vouch stays.; checks re-ran on the node at the block"
  claims: "943bb932022efbe1883388016c7dd2590a9e3f48cb576cc10415d546420c0bee"
related: []
---

## What happens

BDC Token's owner can move a holder's tokens with that holder's ECDSA signature. If another holder's account takes real code, this reverts: the owner sends and earns nothing, so no-vouch stays. Direct transfers still work. The path is open but unused; the owner holds all tokens.

## Evidence

- [ECDSATransfer](https://etherscan.io/address/0xc767d1c12c544f4b6268dfc632b59aa1ae1791a0#code) recovers the holder with ecrecover and moves that address's tokens; it accepts calls from the contract owner only.
- [transfer and approve](https://etherscan.io/address/0xc767d1c12c544f4b6268dfc632b59aa1ae1791a0#code) act for the caller and need no signature.
- The owner [minted 1,000,000 tokens](https://etherscan.io/tx/0x5fb71398946177feecdba4c69ad2e14853eff3511611592b01b9d99cba7a995d) to itself and still holds them.

## Reviewer notes

### Mechanism

ECDSATransfer (lines 100-115) can be called by contractOwner only. It refuses a signature already used, recovers an address (lines 227-254) and moves that address's tokens with _transfer (lines 256-268). An empty recovery yields the zero address, which holds nothing and cannot be credited by a transfer or a mint, so a transfer of any positive amount reverts in SafeMath.sub. A holder other than the owner cannot send the call, so its wallet cannot vouch first in that transaction. The owner sends the call and earns nothing (the tokens move from the recovered holder to the recipient and the owner is paid nothing (check move)); under the owner's sender ruling it is a set party that loses nothing if the check fails, so no-vouch stays. The owner, when it is itself the holder, can send its own signed call. transfer, approve and the allowance functions act for the caller with no signature. The owner can also burn from any account and mint to any account (lines 170-198), with no signature. The owner deployed this token with its transaction number 90 and minted 1,000,000 tokens to itself with number 91. Its count has not moved since, so it is still the first owner, ECDSATransfer was never called successfully here, and no other mint, burn or transfer of these tokens took place.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a path closed for good: the owner is an account without code that has sent transactions, and the signed call passes from it at the block. There is no pause, cap or date in the code.
- Ruled out: a retired copy: the tokens exist here, and this is the later of the two tokens the same owner deployed. The earlier one, 0xff1a3264, has its own card.
- Ruled out: an ERC-1271 or code-size path for holders with real code: recover calls ecrecover alone (line 252).
- Stays no-vouch: the owner sends ECDSATransfer and earns nothing; the tokens move from the recovered holder to the recipient (check move).
- Ruled out: a fixed gas amount: Solidity's ecrecover forwards the remaining gas (line 252).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-23: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #4936: re-judged under the owner's sender ruling: the owner sends and earns nothing; stays no-vouch.
