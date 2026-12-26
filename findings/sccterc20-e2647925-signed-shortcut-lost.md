---
id: sccterc20-e2647925-signed-shortcut-lost
format: 2
title: SCCT holders whose accounts take real code lose signed transfers with a fee
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer moves to real code; the allowed sender sends and earns nothing, so no-vouch stays.
category: migration-notice
pattern: PQ-19
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe2647925adeb0b90d4f16d397f1c21c8475c800f'
  name: SCCTERC20
  code: verified
  code_url: https://etherscan.io/address/0xe2647925adeb0b90d4f16d397f1c21c8475c800f#code
  copies: 1
  upgradeable: 'no'
  admin: '0x441b8f00004620f4d39359d1f0c20ae971988de8'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: no-vouch
action: Tell holders, before their accounts take real code, to send tokens with transfer() instead of by signature.
evidence_level: source
checks:
- id: sender
  source: '0xe2647925adeb0b90d4f16d397f1c21c8475c800f'
  file: SCCTERC20.sol
  lines:
  - 269
  - 270
  has: require(allowedMiner[msg.sender] == 1);
  says: transferBySystem accepts calls only from addresses on the allowed list
  for:
  - evidence-1
  - evidence-2
  - justification
  - what
- id: rec
  source: '0xe2647925adeb0b90d4f16d397f1c21c8475c800f'
  file: SCCTERC20.sol
  line: 288
  has: address theAddress = ecrecover(hash, _v, _r, _s);
  says: the signer is recovered with ecrecover
  for:
  - evidence-1
  - what
- id: cmp
  source: '0xe2647925adeb0b90d4f16d397f1c21c8475c800f'
  file: SCCTERC20.sol
  line: 289
  has: require(theAddress == _from);
  says: the recovered address must be the holder named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: fee
  source: '0xe2647925adeb0b90d4f16d397f1c21c8475c800f'
  file: SCCTERC20.sol
  lines:
  - 295
  - 298
  has: balances[feeBank] = balances[feeBank].add(systemFee);
  says: the holder pays the amount plus a fee in the token, credited to feeBank, not to the sender
  for:
  - justification
  - what
- id: fee-now
  call: '0xe2647925adeb0b90d4f16d397f1c21c8475c800f'
  fn: systemFee()(uint256)
  args: []
  is: '4000'
  says: the fee is 4000 units (0.4 SCCT) at the block
  for:
  - justification
  - what
- id: m1
  call: '0xe2647925adeb0b90d4f16d397f1c21c8475c800f'
  fn: getMinerStatus(address)(uint256)
  args:
  - '0x222dAa632Af2D8EB82e091318A6bC7404E3cC980'
  is: '1'
  says: the first sender set in the constructor is still allowed at the block
  for:
  - what
- id: m2
  call: '0xe2647925adeb0b90d4f16d397f1c21c8475c800f'
  fn: getMinerStatus(address)(uint256)
  args:
  - '0x887f8EEB3F011ddC9C38580De7380b3c033483Ad'
  is: '1'
  says: the second sender set in the constructor is still allowed at the block
  for:
  - what
- id: admin-not
  call: '0xe2647925adeb0b90d4f16d397f1c21c8475c800f'
  fn: getMinerStatus(address)(uint256)
  args:
  - '0x441b8F00004620F4D39359D1f0C20Ae971988DE8'
  is: '0'
  says: the admin account, a holder, is not an allowed sender at the block
  for:
  - notes
- id: add
  source: '0xe2647925adeb0b90d4f16d397f1c21c8475c800f'
  file: SCCTERC20.sol
  lines:
  - 247
  - 250
  has: allowedMiner[_address] = 1;
  says: commonAdmin can allow more senders
  for:
  - notes
- id: cadmin
  call: '0xe2647925adeb0b90d4f16d397f1c21c8475c800f'
  fn: commonAdmin()(address)
  args: []
  is: '0x441b8F00004620F4D39359D1f0C20Ae971988DE8'
  says: commonAdmin is the admin account at the block
  for:
  - evidence-2
- id: m1-code
  code: '0x222daa632af2d8eb82e091318a6bc7404e3cc980'
  is: empty
  says: the first allowed sender has no code at the block
  for:
  - notes
- id: m2-code
  code: '0x887f8eeb3f011ddc9c38580de7380b3c033483ad'
  is: empty
  says: the second allowed sender has no code at the block
  for:
  - notes
- id: m1-nonce
  nonce: '0x222daa632af2d8eb82e091318a6bc7404e3cc980'
  is: 4
  says: the first allowed sender has sent 4 transactions by the block
  for:
  - notes
- id: m2-nonce
  nonce: '0x887f8eeb3f011ddc9c38580de7380b3c033483ad'
  is: 0
  says: the second allowed sender has sent no transaction by the block
  for:
  - notes
- id: tx
  tx: '0x4a6f7e504d2e54b7afd4a8b20b7a3a253de640430f221db12a57b1a46e2a4c1c'
  to: '0xe2647925adeb0b90d4f16d397f1c21c8475c800f'
  ok: true
  says: a transferBySystem call from the first allowed sender succeeded (block 7,411,641)
  for:
  - evidence-2
- id: tx-logs
  logs: '0xe2647925adeb0b90d4f16d397f1c21c8475c800f'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  from: 7411641
  to: 7411641
  has: 441b8f00004620f4d39359d1f0c20ae971988de8
  count: 2
  says: 'that block holds two token transfers from the admin account: the amount and the fee'
  for:
  - evidence-2
- id: n-before
  nonce: '0x222daa632af2d8eb82e091318a6bc7404e3cc980'
  is: 1
  at: 7411640
  says: the first allowed sender had sent 1 transaction before that block
  for:
  - evidence-2
- id: n-after
  nonce: '0x222daa632af2d8eb82e091318a6bc7404e3cc980'
  is: 2
  at: 7411641
  says: it sent one more in that block
  for:
  - evidence-2
- id: direct
  source: '0xe2647925adeb0b90d4f16d397f1c21c8475c800f'
  file: SCCTERC20.sol
  lines:
  - 109
  - 111
  has: require(_value <= balances[msg.sender]);
  says: transfer spends the caller's own balance and asks for no signature
  for:
  - action
  - evidence-3
  - justification
  - what
- id: direct-move
  source: '0xe2647925adeb0b90d4f16d397f1c21c8475c800f'
  file: SCCTERC20.sol
  lines:
  - 114
  - 115
  has: balances[msg.sender] = balances[msg.sender].sub(_value);
  says: transfer debits the caller
  for:
  - evidence-3
  - what
- id: enabled
  call: '0xe2647925adeb0b90d4f16d397f1c21c8475c800f'
  fn: enable()(bool)
  args: []
  is: 'true'
  says: direct transfers are enabled at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: direct-ok
  call: '0xe2647925adeb0b90d4f16d397f1c21c8475c800f'
  fn: transfer(address,uint256)(bool)
  args:
  - '0x222dAa632Af2D8EB82e091318A6bC7404E3cC980'
  - '1'
  is: 'true'
  says: a direct transfer by a holder succeeds at the block
  from: '0x441b8F00004620F4D39359D1f0C20Ae971988DE8'
  for:
  - action
  - evidence-3
  - justification
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-e2647925, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-205, the reader who settled the row (also its author)
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: The SCCT token: a holder signs a transfer, only a listed sender can send it, and transfer does the
    same directly: PQ-19, INFORMATIONAL, liveness, no-vouch for holders who are not such senders. The path is open
    but old. The refuter agreed. Mine: the 2019 example is the contract''s own admin account, and the card now says
    so.'
- who: "reader-205"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks and header facts re-ran ok, no duplicate. The SCCT token: a holder signs a transfer, only a listed sender can send it, and transfer does the same directly: PQ-19, INFORMATIONAL, liveness, no-vo"
  claims: "367234866ec536e6dc23f8187af8162fff478787b1553256aa730138f1b65d3b"
- who: "skylenet:T-01a2a622-2f92-7672-9f07-5663d8ed09a0, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: all claims hold: the allowed sender submits the signed transfer and is paid nothing, the fee goes to feeBank; no-vouch stays; checks ok on node"
  claims: "812f2a2752ca95c74b9d920b52e85c02c502cad71701ab9a8cd7e712bbfe38e1"
related: []
---

## What happens

Allowed senders can submit a holder's signed SCCT transfer for a fee in SCCT. The fee goes to feeBank, not the sender, so a holder who is not an allowed sender cannot vouch and its signature fails once its account takes real code. It can still call transfer itself.

## Evidence

- [transferBySystem](https://etherscan.io/address/0xe2647925adeb0b90d4f16d397f1c21c8475c800f#code) accepts calls from allowed senders only, and requires the address recovered from the signature to be the holder named in the call.
- [A signed transfer](https://etherscan.io/tx/0x4a6f7e504d2e54b7afd4a8b20b7a3a253de640430f221db12a57b1a46e2a4c1c) was sent by an allowed sender for the contract's admin account in March 2019, and it succeeded.
- [transfer](https://etherscan.io/address/0xe2647925adeb0b90d4f16d397f1c21c8475c800f#code) moves the caller's own tokens without a signature. Transfers are enabled.

## Reviewer notes

### Mechanism

transferBySystem (lines 269-307) requires allowedMiner[msg.sender] == 1 (line 270), an unused trade id (line 271), different parties (line 272), an expiry not more than a day past (lines 275-276) and a holder balance that covers the amount plus systemFee (lines 279-280). It hashes the expiry, a constant tag, the trade id, both parties and the amount (lines 283-285), calls ecrecover (line 288) and requires the result to equal _from (line 289). It then debits _from, credits feeBank with systemFee and credits _to (checks fee, fee-now); the sender is paid nothing. Under the owner's sender ruling the allowed sender is a set party that loses nothing if the check fails, so no-vouch stays. There is no other branch for a holder with real code: ecrecover then returns zero and line 289 reverts. The function calls no other contract, so the holder's code does not run inside it. The sender list is set by commonAdmin (lines 247-255). transfer (lines 109-118) moves msg.sender's tokens while enable is true; approve with transferFrom also needs no signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: transferBySystem compares the ecrecover result with _from and has no other branch (lines 288-289).
- Ruled out: a holder that submits its own signed transfer: line 270 admits allowed senders only. The largest known holder, the admin account, is not on the list at the block; as commonAdmin it can add any address, itself included (lines 247-250). A holder that is an allowed sender could vouch in its own call.
- Stays no-vouch: the allowed sender sends transferBySystem and earns nothing; the fee goes to feeBank (checks sender, fee, fee-now).
- Ruled out: a closed path: both senders set in the constructor are still allowed at the block, and commonAdmin can add others. transferBySystem does not read enable. The first sender has sent 4 transactions, the second none; neither holds ETH at the block.
- Ruled out: a sender that calls the holder's wallet first: the two senders set in the constructor have no code at the block. commonAdmin could allow a sender contract that does this; whether other senders were added is not known from the reads made.
- Ruled out: a stored signature checked again later: the signature is checked in the same call that moves the tokens (lines 288-301).
- Ruled out: a fixed gas amount for the recovery: the source calls ecrecover without a gas amount, and the compiled call forwards the remaining gas.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #5009: re-judged under the owner's sender ruling: the allowed sender sends and earns nothing; stays no-vouch.
