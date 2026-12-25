---
id: bdctoken-ff1a3264-signed-shortcut-lost
format: 2
title: BDCToken holders other than its owner lose signed transfers with real code
status: confirmed
severity: INFORMATIONAL
justification: Signed transfers stop for a non-owner holder with real code; the owner sends and earns nothing; direct transfers work.
category: migration-notice
pattern: PQ-19
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xff1a326484b877d8f3b96d72dd0451ec1fd1ef38'
  name: BDCToken
  code: verified
  code_url: https://etherscan.io/address/0xff1a326484b877d8f3b96d72dd0451ec1fd1ef38#code
  copies: 2
  family: '0x25b206f1d7c269e5ae8503953030c7a0c98c2193f217a09e00e13b88bcc71ff1'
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
  source: '0xff1a326484b877d8f3b96d72dd0451ec1fd1ef38'
  file: BDCToken.sol
  line: 108
  has: address from = recover(_hash, _sig);
  says: ECDSATransfer takes the holder from the recovered signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: move
  source: '0xff1a326484b877d8f3b96d72dd0451ec1fd1ef38'
  file: BDCToken.sol
  line: 110
  has: _transfer(from, _to, _value);
  says: the recovered holder's tokens move to the recipient
  for:
  - evidence-1
  - what
- id: gate
  source: '0xff1a326484b877d8f3b96d72dd0451ec1fd1ef38'
  file: BDCToken.sol
  lines:
  - 96
  - 104
  has: onlyContractOwner()
  says: ECDSATransfer carries the owner-only modifier
  for:
  - evidence-1
  - what
- id: gate-body
  source: '0xff1a326484b877d8f3b96d72dd0451ec1fd1ef38'
  file: BDCToken.sol
  lines:
  - 10
  - 13
  has: require(contractOwner == msg.sender);
  says: the modifier refuses every caller except the contract owner
  for:
  - evidence-1
  - what
- id: precompile
  source: '0xff1a326484b877d8f3b96d72dd0451ec1fd1ef38'
  file: BDCToken.sol
  line: 240
  has: return ecrecover(hash, v, r, s);
  says: the recovery is a plain ecrecover, with no fixed gas and no ERC-1271 path
  for:
  - evidence-1
  - what
- id: debit
  source: '0xff1a326484b877d8f3b96d72dd0451ec1fd1ef38'
  file: BDCToken.sol
  line: 253
  has: balances[_from] = balances[_from].sub(_value);
  says: the tokens are taken from the recovered address's balance
  for:
  - what
- id: sub
  source: '0xff1a326484b877d8f3b96d72dd0451ec1fd1ef38'
  file: BDCToken.sol
  lines:
  - 38
  - 42
  has: require(b <= a);
  says: the debit reverts when the balance is too small
  for:
  - what
- id: nonzero-to
  source: '0xff1a326484b877d8f3b96d72dd0451ec1fd1ef38'
  file: BDCToken.sol
  line: 251
  has: require(_to != address(0));
  says: a transfer cannot credit the zero address
  for:
  - notes
- id: nonzero-mint
  source: '0xff1a326484b877d8f3b96d72dd0451ec1fd1ef38'
  file: BDCToken.sol
  line: 174
  has: require(_account != address(0));
  says: a mint cannot credit the zero address
  for:
  - notes
- id: transfer
  source: '0xff1a326484b877d8f3b96d72dd0451ec1fd1ef38'
  file: BDCToken.sol
  lines:
  - 91
  - 94
  has: _transfer(msg.sender, _to, _value);
  says: a holder moves its own tokens directly, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve
  source: '0xff1a326484b877d8f3b96d72dd0451ec1fd1ef38'
  file: BDCToken.sol
  lines:
  - 126
  - 132
  has: allowed[msg.sender][_spender] = _value;
  says: a holder approves a spender directly, with no signature
  for:
  - action
  - evidence-2
  - justification
- id: handover
  source: '0xff1a326484b877d8f3b96d72dd0451ec1fd1ef38'
  file: BDCToken.sol
  lines:
  - 15
  - 18
  has: contractOwner = _to;
  says: the owner can hand the owner role to another address
  for:
  - admin
- id: owner
  call: '0xff1a326484b877d8f3b96d72dd0451ec1fd1ef38'
  fn: contractOwner()(address)
  args: []
  is: '0x6c643992d016d077cf426de39b207304297a3166'
  says: the contract owner at the block
  for:
  - admin
  - evidence-3
  - what
- id: owner-code
  code: '0x6c643992d016d077cf426de39b207304297a3166'
  is: empty
  says: the owner's account has no code at the block
  for:
  - notes
- id: owner-sends
  call: '0xff1a326484b877d8f3b96d72dd0451ec1fd1ef38'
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
  call: '0xff1a326484b877d8f3b96d72dd0451ec1fd1ef38'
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
  call: '0xff1a326484b877d8f3b96d72dd0451ec1fd1ef38'
  fn: ECDSATransfer(address,uint256,bytes32,bytes)(bytes32)
  args:
  - '0x000000000000000000000000000000000000dead'
  - '1'
  - '0x6ef2fc4cfaf309ec33542bbc0393261ed43f1df2f195a0343a24415a3e85bc77'
  - '0xfa1a9afc38913ca45feb4fe717dc458f4fe4938608ef65b26cdc1b8f7388302911739290edf665c278049c97109daa1502ebcd85534f178e2a3809d4b9e817281d'
  from: '0x6c643992d016d077cf426de39b207304297a3166'
  reverts: true
  says: when the recovery returns nothing (here for an invalid v), a signed transfer of one unit reverts
  for:
  - justification
  - what
- id: zero-balance
  call: '0xff1a326484b877d8f3b96d72dd0451ec1fd1ef38'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: '0'
  says: the zero address, which an empty recovery yields, holds no tokens
  for:
  - what
- id: direct
  call: '0xff1a326484b877d8f3b96d72dd0451ec1fd1ef38'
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
  call: '0xff1a326484b877d8f3b96d72dd0451ec1fd1ef38'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6c643992d016d077cf426de39b207304297a3166'
  is: '1000000'
  says: the owner holds 1,000,000 units, the whole amount minted here
  for:
  - evidence-3
  - what
- id: mint
  tx: '0xa5f29bae3126dd526bef4d5d58841e33b5943a02737ac59fb09d36782511e33d'
  to: '0xff1a326484b877d8f3b96d72dd0451ec1fd1ef38'
  ok: true
  says: the owner minted 1,000,000 units to itself (its transaction number 89)
  for:
  - evidence-3
  - what
- id: n-deploy
  nonce: '0x6c643992d016d077cf426de39b207304297a3166'
  is: 89
  at: 6708145
  says: the owner's count is 89 right after it deployed this token with transaction number 88
  for:
  - what
- id: n-mint
  nonce: '0x6c643992d016d077cf426de39b207304297a3166'
  is: 90
  at: 6708180
  says: the mint is the owner's first transaction after deploying this token
  for:
  - what
- id: deploy2
  tx: '0xdffbefb1d3320d633a3c2b7eec5474f67db8912b9f7aa1e3455a0673cb45cc9b'
  ok: true
  says: the owner's next transaction, number 90, deploys another token
  for:
  - what
- id: mint2
  tx: '0x5fb71398946177feecdba4c69ad2e14853eff3511611592b01b9d99cba7a995d'
  to: '0xc767d1c12c544f4b6268dfc632b59aa1ae1791a0'
  ok: true
  says: the owner's last transaction, number 91, calls the other token
  for:
  - what
- id: n-now
  nonce: '0x6c643992d016d077cf426de39b207304297a3166'
  is: 92
  says: the owner has sent nothing since, so it never sent a signed transfer here
  for:
  - what
- id: other-owner
  call: '0xc767d1c12c544f4b6268dfc632b59aa1ae1791a0'
  fn: contractOwner()(address)
  args: []
  is: '0x6c643992d016d077cf426de39b207304297a3166'
  says: the other token has the same owner
  for:
  - notes
- id: other-name
  call: '0xc767d1c12c544f4b6268dfc632b59aa1ae1791a0'
  fn: name()(string)
  args: []
  is: BDC Token
  says: the other token is named BDC Token
  for:
  - notes
- id: other-hold
  call: '0xc767d1c12c544f4b6268dfc632b59aa1ae1791a0'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6c643992d016d077cf426de39b207304297a3166'
  is: '1000000'
  says: the owner holds 1,000,000 units of the other token too
  for:
  - notes
- id: no-fee
  source: '0xff1a326484b877d8f3b96d72dd0451ec1fd1ef38'
  file: BDCToken.sol
  lines:
  - 244
  - 256
  has: balances[_to] = balances[_to].add(_value);
  says: _transfer moves the holder's tokens to the recipient only; it pays the owner who sends nothing
  for:
  - what
  - justification
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-ff1a3264, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: refuted
  note: 'disagree: title: leave out the owner, the only holder and only allowed sender, which can vouch in its own
    call. Suggested: ''BDCToken holders other than its owner lose signed transfers with real code''; justification:
    same correction. Suggested: ''Signed transfers stop for a holder, other than the owner, that moves to real code;
    direct transfers still work.''; action: the direct calls are for after the account takes real code, not before.
    Suggested: ''Tell holders that once their account takes real code, signe (the card was edited after this answer)'
- who: reader-205, the reader who settled the row (also its author)
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: BDCToken: a holder signs a transfer, only the contract''s owner can send it, and transfer does the
    same directly: PQ-19, INFORMATIONAL, liveness, no-vouch for holders other than the owner, who holds the whole
    supply today and could vouch in its own call. Not a retired copy: the signed call still passes and the supply
    is here, though the owner deployed a later token, 0xc767d1c1, with other code. Mine after the refuter''s objections:
    the title and justification leave the owner out, and the action''s timing.'
- who: "reader-205"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks and header facts re-ran ok, no duplicate. BDCToken: a holder signs a transfer, only the contract's owner can send it, and transfer does the same directly: PQ-19, INFORMATIONAL, liveness, no-vou"
  claims: "77f453739de381f4a73311de8f4d3cc037952f1de0a7544578bd96572c0414e0"
- who: "skylenet:T-01a2a614-a12c-70ee-b0bf-f97cb2d9384f, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Signed transfers stop for a non-owner holder with real code; the owner sends and earns nothing; direct transfers work.; checks re-ran on the node at the block"
  claims: "1496501d2f41f5493703476b9be9931524d9eb9fb0f59b9ddc861e553eb33c06"
related: []
---

## What happens

BDCToken's owner can move a holder's tokens on that holder's ECDSA signature and earns nothing. If another holder's account takes real code, this reverts: only the owner sends the call, so that holder cannot vouch. Direct transfers still work. The path is open but unused; the owner holds all tokens.

## Evidence

- [ECDSATransfer](https://etherscan.io/address/0xff1a326484b877d8f3b96d72dd0451ec1fd1ef38#code) recovers the holder with ecrecover and moves that address's tokens; it accepts calls from the contract owner only.
- [transfer and approve](https://etherscan.io/address/0xff1a326484b877d8f3b96d72dd0451ec1fd1ef38#code) act for the caller and need no signature.
- The owner [minted 1,000,000 units](https://etherscan.io/tx/0xa5f29bae3126dd526bef4d5d58841e33b5943a02737ac59fb09d36782511e33d) to itself and still holds them.

## Reviewer notes

### Mechanism

ECDSATransfer (lines 96-111) can be called by contractOwner only. It recovers an address from the signature (lines 215-242) and moves that address's tokens with _transfer (lines 244-256). An empty recovery yields the zero address, which holds nothing and cannot be credited by a transfer or a mint, so a transfer of any positive amount reverts in SafeMath.sub. A holder other than the owner cannot send the call, so its wallet cannot vouch first in that transaction. The owner, when it is itself the holder, can send its own signed call, and at the block it holds everything minted. transfer, approve and the allowance functions act for the caller with no signature. The owner's account sent three transactions after deploying this token: the mint here, the deployment of a second token, 0xc767d1c1 (BDC Token), and a call to it. Its count has not moved since, so ECDSATransfer was never called successfully here. The owner sends the call and earns nothing: ECDSATransfer moves the recovered holder's tokens to the recipient only (check no-fee); under the owner's sender ruling the owner is a set party that loses nothing if the check fails, so no-vouch stays.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: a retired copy: 2,800 blocks later the same owner deployed 0xc767d1c1 (BDC Token) and holds 1,000,000 units there too, which suggests a replacement. Nothing on chain retires this address: no pause or migration exists in its code, its tokens still exist, and a signed transfer and a direct transfer both pass at the block. The second token is a separate address and has no part in this card.
- Ruled out: a path closed for good: the owner is an account without code that has sent transactions, and the signed call passes from it at the block.
- Ruled out: an ERC-1271 or code-size path for holders with real code: recover calls ecrecover alone (line 240).
- Ruled out: unfixed: third-party, as the row's note proposed: the holder is the one who loses the signed transfer. The owner has no claim on it.
- Ruled out: a fixed gas amount: Solidity's ecrecover forwards the remaining gas (line 240).
- Sender ruling: the contract owner sends ECDSATransfer and earns nothing (check no-fee); a holder other than the owner does not send it.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #4936: re-judged under the owner's sender ruling: the owner sends and earns nothing; stays no-vouch; 2 addresses run this code at the block.
