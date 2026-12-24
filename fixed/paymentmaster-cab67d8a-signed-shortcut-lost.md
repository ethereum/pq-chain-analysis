---
id: paymentmaster-cab67d8a-signed-shortcut-lost
format: 2
title: Payers' relayed token transfers stop if their account takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the payer moves to real code; the receiver sends and is paid the tokens, so it calls the wallet first.
category: migration-notice
pattern: PQ-19
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcab67d8ad332781ca2918591d927b1dfedffa6f2'
  name: PaymentMaster
  code: bytecode
  code_url: https://etherscan.io/address/0xcab67d8ad332781ca2918591d927b1dfedffa6f2#code
  copies: 1
  upgradeable: 'no'
  admin: '0x320f07779c38da72ab29407bb8dc5275680d3536'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Before a payer's account takes real code, send tokens directly with token.transfer or the unsigned batch
  transfer 0x317e248a.
evidence_level: bytecode
checks:
- id: code
  code: '0xcab67d8ad332781ca2918591d927b1dfedffa6f2'
  is: contract
  bytes: 10193
  says: the address holds 10,193 bytes of contract code
  for:
  - notes
- id: owner
  call: '0xcab67d8ad332781ca2918591d927b1dfedffa6f2'
  fn: owner()(address)
  is: '0x320f07779c38da72ab29407bb8dc5275680d3536'
  says: owner() returns 0x320f07779c38da72ab29407bb8dc5275680d3536
  for:
  - notes
- id: owner-code
  code: '0x320f07779c38da72ab29407bb8dc5275680d3536'
  is: empty
  says: the owner address holds no code
  for:
  - notes
- id: owner-nonce
  nonce: '0x320f07779c38da72ab29407bb8dc5275680d3536'
  is: 306
  says: the owner account has a nonce of 306
  for:
  - notes
- id: sel-exec
  selector: '0xcab67d8ad332781ca2918591d927b1dfedffa6f2'
  fn: executeMetaTransfer((address,address,address,uint256,uint256,uint256),bytes)
  says: the contract has executeMetaTransfer (selector 0x9716343a)
  for:
  - what
- id: sel-up1
  selector: '0xcab67d8ad332781ca2918591d927b1dfedffa6f2'
  fn: upgradeTo(address)
  absent: true
  says: the contract has no upgradeTo function
  for:
  - evidence-2
- id: sel-up2
  selector: '0xcab67d8ad332781ca2918591d927b1dfedffa6f2'
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the contract has no upgradeToAndCall function
  for:
  - evidence-2
- id: erc1271
  bytecode: '0xcab67d8ad332781ca2918591d927b1dfedffa6f2'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 selector in either form
  for:
  - action
  - evidence-2
  - what
- id: ecrecover
  bytecode: '0xcab67d8ad332781ca2918591d927b1dfedffa6f2'
  has: 60019060a0016020604051602081039080840390855afa
  says: the code holds the ecrecover call sequence ending in STATICCALL
  for:
  - evidence-1
  - justification
  - what
- id: halforder
  bytecode: '0xcab67d8ad332781ca2918591d927b1dfedffa6f2'
  has: 7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0
  says: the code holds the secp256k1 half-order bound of ECDSA recovery
  for:
  - evidence-1
  - what
- id: byz
  bytecode: '0xcab67d8ad332781ca2918591d927b1dfedffa6f2'
  has: 63f645eedf
  says: the code holds the ECDSAInvalidSignature error selector
  for:
  - what
- id: eip712
  call: '0xcab67d8ad332781ca2918591d927b1dfedffa6f2'
  fn: eip712Domain()(bytes1,string,string,uint256,address,bytes32,uint256[])
  is:
  - '0x0f'
  - PaymentMaster
  - '1'
  - 1
  - '0xcab67d8ad332781ca2918591d927b1dfedffa6f2'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - []
  says: eip712Domain() names PaymentMaster version 1 on chain 1 at this address
  for:
  - evidence-3
  - name
  - what
- id: typehash
  call: '0xcab67d8ad332781ca2918591d927b1dfedffa6f2'
  fn: FORWARD_TYPEHASH()(bytes32)
  is: '0x4dd11e7f07e92ae75120d9e29abddb864e340bfc28fe15474a2b972de5fe5b73'
  says: FORWARD_TYPEHASH() is the hash of the ForwardRequest type string
  for:
  - evidence-3
  - what
- id: domain
  call: '0xcab67d8ad332781ca2918591d927b1dfedffa6f2'
  fn: domainSeparator()(bytes32)
  is: '0x4f610d49a93fac93053f3810dcca3d5c9fee21f92bccadc906295b92be92b051'
  says: domainSeparator() returns the EIP-712 separator of that domain
  for:
  - evidence-3
  - what
- id: digest
  call: '0xcab67d8ad332781ca2918591d927b1dfedffa6f2'
  fn: getDigest((address,address,address,uint256,uint256,uint256))(bytes32)
  args:
  - - '0xC02aaA39b223FE8D0A0e5C4F27eAD9083C756Cc2'
    - '0x1111111111111111111111111111111111111111'
    - '0x2222222222222222222222222222222222222222'
    - 5
    - 7
    - 9
  is: '0xe5d9bbbf90910e7f68d45012ebd4195c1b5383d04b865b47a4470501057b68c2'
  says: getDigest of (token, from, to, amount, nonce, deadline) equals the EIP-712 hash of those six fields
  for:
  - evidence-3
  - what
- id: isvalid
  call: '0xcab67d8ad332781ca2918591d927b1dfedffa6f2'
  fn: isValidToken(address)(bool)
  args:
  - '0xC02aaA39b223FE8D0A0e5C4F27eAD9083C756Cc2'
  is: true
  says: WETH passes isValidToken at the block
  for:
  - notes
- id: blacklisted
  call: '0xcab67d8ad332781ca2918591d927b1dfedffa6f2'
  fn: blacklistedTokens(address)(bool)
  args:
  - '0xC02aaA39b223FE8D0A0e5C4F27eAD9083C756Cc2'
  is: false
  says: WETH is not on the token blacklist at the block
  for:
  - notes
- id: nonce0
  call: '0xcab67d8ad332781ca2918591d927b1dfedffa6f2'
  fn: nonces(address)(uint256)
  args:
  - '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  is: 0
  says: the sample payer's nonce is 0 at the block
  for:
  - notes
- id: recv
  call: '0xcab67d8ad332781ca2918591d927b1dfedffa6f2'
  fn: executeMetaTransfer((address,address,address,uint256,uint256,uint256),bytes)()
  args:
  - - '0xC02aaA39b223FE8D0A0e5C4F27eAD9083C756Cc2'
    - '0x1111111111111111111111111111111111111111'
    - '0x2222222222222222222222222222222222222222'
    - 5
    - 0
    - 99999999999
  - 0x
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: Only receiver can execute
  says: a caller other than the request's receiver reverts, so the receiver sends the call
  for:
  - justification
  - what
- id: empty
  call: '0xcab67d8ad332781ca2918591d927b1dfedffa6f2'
  fn: executeMetaTransfer((address,address,address,uint256,uint256,uint256),bytes)()
  args:
  - - '0xC02aaA39b223FE8D0A0e5C4F27eAD9083C756Cc2'
    - '0x1111111111111111111111111111111111111111'
    - '0x2222222222222222222222222222222222222222'
    - 5
    - 0
    - 99999999999
  - 0x
  from: '0x2222222222222222222222222222222222222222'
  reverts_with: '0xfce698f7'
  says: an empty signature reverts with ECDSAInvalidSignatureLength
  for:
  - what
- id: wrong
  call: '0xcab67d8ad332781ca2918591d927b1dfedffa6f2'
  fn: executeMetaTransfer((address,address,address,uint256,uint256,uint256),bytes)()
  args:
  - - '0xC02aaA39b223FE8D0A0e5C4F27eAD9083C756Cc2'
    - '0x1111111111111111111111111111111111111111'
    - '0x2222222222222222222222222222222222222222'
    - 5
    - 0
    - 99999999999
  - '0x0ff5dbacadbca3d84646929e6cfba9a4fe0f9eb8a11e0e2b91b8250d8dd4f3f754d136d97082addbb9a0650c19c5c428cdc34c9b2b5acb92caef390b1ab706561b'
  from: '0x2222222222222222222222222222222222222222'
  reverts_with: 'Invalid signature: wrong signer'
  says: a valid signature by another key does not match the payer
  for:
  - evidence-1
  - justification
  - what
- id: valid
  call: '0xcab67d8ad332781ca2918591d927b1dfedffa6f2'
  fn: executeMetaTransfer((address,address,address,uint256,uint256,uint256),bytes)()
  args:
  - - '0xC02aaA39b223FE8D0A0e5C4F27eAD9083C756Cc2'
    - '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
    - '0x2222222222222222222222222222222222222222'
    - 5
    - 0
    - 99999999999
  - '0xba4bd19987885b81a1f5f137efac936a3e2daccdd5cf4b8256f31fbaebaed56c42d9d6be1fd7310adfa547b79d02f07374eb7d4c386dc96062e2191d72c7d2b41b'
  from: '0x2222222222222222222222222222222222222222'
  is: 0x
  override:
    '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2':
      code: '0x600160005260206000f3'
  says: the payer's own signature passes and the stubbed token transfer returns true
  for:
  - evidence-1
  - justification
  - what
- id: tokencall
  call: '0xcab67d8ad332781ca2918591d927b1dfedffa6f2'
  fn: executeMetaTransfer((address,address,address,uint256,uint256,uint256),bytes)()
  args:
  - - '0xC02aaA39b223FE8D0A0e5C4F27eAD9083C756Cc2'
    - '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
    - '0x2222222222222222222222222222222222222222'
    - 5
    - 0
    - 99999999999
  - '0xba4bd19987885b81a1f5f137efac936a3e2daccdd5cf4b8256f31fbaebaed56c42d9d6be1fd7310adfa547b79d02f07374eb7d4c386dc96062e2191d72c7d2b41b'
  from: '0x2222222222222222222222222222222222222222'
  reverts: true
  override:
    '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2':
      code: '0x5f3560e01c6318160ddd146011575f5ffd5b60015f5260205ff3'
  says: after the signature check the contract calls the token, which reverts here
  for:
  - what
- id: batch-gate
  call: '0xcab67d8ad332781ca2918591d927b1dfedffa6f2'
  data: '0xe66ec5dc000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000001000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc20000000000000000000000001111111111111111111111111111111111111111000000000000000000000000222222222222222222222222222222222222222200000000000000000000000000000000000000000000000000000000000000050000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: Only receiver can execute
  says: the batch selector 0xe66ec5dc has the same receiver gate
  for:
  - what
- id: eip-amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 makes ecrecover return nothing for real code and lets only the signer's code vouch
  for:
  - action
  - justification
  - what
- id: transferfrom
  call: '0xcab67d8ad332781ca2918591d927b1dfedffa6f2'
  fn: executeMetaTransfer((address,address,address,uint256,uint256,uint256),bytes)()
  args:
  - - '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
    - '0x70997970c51812dc3a010c7d01b50e0d17dc79c8'
    - '0x2222222222222222222222222222222222222222'
    - 5
    - 0
    - 99999999999
  - '0xba4bd19987885b81a1f5f137efac936a3e2daccdd5cf4b8256f31fbaebaed56c42d9d6be1fd7310adfa547b79d02f07374eb7d4c386dc96062e2191d72c7d2b41b'
  from: '0x2222222222222222222222222222222222222222'
  reverts_with: '0x23b872dd00000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c800000000000000000000000022222222222222222222222222222222222222220000000000000000000000000000000000000000000000000000000000000005'
  override:
    '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2':
      code: '0x60003560e01c6318160ddd14601957366000600037366000fd5b600160005260206000f3'
  says: after recovering the payer, the same call pulls the tokens with transferFrom(payer, receiver, amount), paying the receiver who sends
  for:
  - action
  - justification
  - what
- id: batch-direct
  call: '0xcab67d8ad332781ca2918591d927b1dfedffa6f2'
  data: '0x317e248a00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000001000000000000000000000000111111111111111111111111111111111111111100000000000000000000000022222222222222222222222222222222222222220000000000000000000000000000000000000000000000000000000000000005'
  from: '0x3333333333333333333333333333333333333333'
  reverts_with: '0x23b872dd000000000000000000000000333333333333333333333333333333333333333300000000000000000000000022222222222222222222222222222222222222220000000000000000000000000000000000000000000000000000000000000005'
  override:
    '0x1111111111111111111111111111111111111111':
      code: '0x60003560e01c6318160ddd14601957366000600037366000fd5b600160005260206000f3'
  says: the unsigned batch transfer 0x317e248a calls transferFrom(msg.sender, recipient, amount) directly
  for:
  - action
  - justification
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-cab67d8a, the row's refuter
  date: 2026-12-20
  by: ai-assisted
  verdict: refuted
  note: 'disagree: pattern: this is a relayed transfer whose signature is checked in the same call that pulls the
    payer''s tokens; the payer''s tokens stay in its account and can be moved or the allowance revoked without migrating,
    and the payer keeps a direct path (token.transfer or the contract''s unsigned batch transfer 0x317e248a), so
    it is PQ-19 signed-shortcut-lost, not PQ-15; severity: a PQ-19 migration notice is INFORMATIONAL (liveness),
    not CRITICAL funds-loss; nothing is locked and no party loses funds it h (the card was edited after this answer)'
- who: reader-168, the reader who settled the row (also its author)
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Unverified PaymentMaster contract 0xcab67d8a (10,193 bytes): executeMetaTransfer (0x9716343a) and
    the batch function (0xe66ec5dc) require msg.sender == receiver, recover the EIP-712 payer with ecrecover and
    call token.transferFrom(payer, receiver, amount); no ERC-1271 selector, no upgrade or setter changes the check.
    Corrected after the refuter objected to PQ-15/CRITICAL: the signature is checked in the same call that pulls
    the tokens (a relayed call), the payer keeps its tokens and can move them or revoke the allowance without migrating,
    and it can pay directly with token.transfer or the contract''s unsigned batch transfer 0x317e248a. Re-rated
    PQ-19 signed-shortcut-lost, migration notice, INFORMATIONAL, liveness, unfixed no-vouch (the receiver sends
    the transaction and the payer''s code cannot have run first in it). Rewrote issue, pattern, severity, impact,
    unfixed, title, justification, action, What happens, mechanism and ruled_out; added the transferfrom and batch-direct
    checks; submit ACCEPTED and the verifier accepted; candidate (bytecode).'
- who: "reader-168"
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeMetaTransfer (0x9716343a) recovers the EIP-712 payer with ecrecover and pulls tokens; direct transfer remains, and the receiver sends so the payer's code cannot run first to vouch."
  claims: "3a31013bcad1e22a3fee9556a10e03fc625f17aad3b947e165a8040a899a3495"
- who: "skylenet:T-01a2a622-2f92-7672-9f07-5663d8ed09a0, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the receiver sends executeMetaTransfer and is paid the tokens, so it can call the payer's wallet first and the wallet vouches."
- who: "skylenet:T-01a2a622-2f92-7672-9f07-5663d8ed09a0, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: all claims hold: the receiver sends executeMetaTransfer and is paid the tokens, so it can call the payer's wallet first; checks ok on node"
  claims: "51795356e052a9c8e63c831a7efcd0830b35e1ca90bc7dac15165ab82d2501d9"
related: []
---

## What happens

Payers sign EIP-712 requests; receivers redeem them with executeMetaTransfer or a batch call. The receiver sends and is paid the tokens, so it can call the payer's wallet first. If the payer's account takes real code, recovery returns nothing and the relayed path stops; direct transfer still works.

## Evidence

- [The code](https://etherscan.io/address/0xcab67d8ad332781ca2918591d927b1dfedffa6f2#code) recovers the payer with ecrecover and reverts unless the recovered address equals the payer.
- [The contract](https://etherscan.io/address/0xcab67d8ad332781ca2918591d927b1dfedffa6f2#code) has no upgrade and no ERC-1271 check, so a failed recovery cannot be fixed here.
- [The contract](https://etherscan.io/address/0xcab67d8ad332781ca2918591d927b1dfedffa6f2#code) hashes each request under the PaymentMaster EIP-712 domain, binding token, payer, receiver, amount, nonce and deadline.

## Reviewer notes

### Mechanism

executeMetaTransfer (selector 0x9716343a) takes a request (token, from, to, amount, nonce, deadline) and a signature; the batch function 0xe66ec5dc takes up to 20 of them. Both require msg.sender == to ("Only receiver can execute"). The checks are: isValidToken(token) (code, not blacklisted, totalSupply() > 0), block.timestamp <= deadline, nonces[from] == nonce, from and to nonzero and different, amount > 0. The digest is EIP-712 over the six fields with the contract's domain separator and ForwardRequest typehash. Recovery uses an ECDSA helper: it rejects s above the secp256k1 half-order, staticcalls 0x01 (ecrecover), requires the recovered address to equal from ("Invalid signature: wrong signer"), and reverts with ECDSAInvalidSignature on failure. It increments nonces[from] and calls token.transferFrom(from, to, amount). The code has no ERC-1271 selector and no upgrade or setter changes the check. Under EIP-8151 an account with real code makes ecrecover return nothing, so the call reverts and the relayed path stops for that payer; an EIP-7702 delegation still recovers. The payer keeps its tokens and can move them or revoke the allowance without migrating; it can also pay directly with token.transfer or the contract's unsigned batch transfer 0x317e248a. The receiver sends the transaction and is paid the tokens (checks recv, transferfrom); under the owner's sender ruling it can call the payer's wallet first, whose code vouches: covered by the amended EIP-8151.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: no 0x1626ba7e or shifted selector, and the only signature check is ecrecover.
- Ruled out: a fix by the owner: no upgrade selector; owner() is 0x320f0777...3536 (no code, nonce 306) can only withdraw funds, blacklist tokens and transfer ownership; none changes the check.
- Ruled out: the payer's direct path: its tokens stay in its account, it can move them or revoke the allowance without migrating, and it can pay with token.transfer or the unsigned batch transfer 0x317e248a.
- Ruled out: PQ-15: the signature is checked in the same call that pulls the tokens (a relayed call), and the payer can take the request back without migrating; this is PQ-19.
- Ruled out: a fixed-gas finding: the contract forwards all gas to ecrecover.
- Ruled out: the batch function: selector 0xe66ec5dc has the same receiver gate and verification path (batch-gate).
- Ruled out: other copies or a proxy: copies is 1, no DELEGATECALL and no EIP-1967 slots.
- Covered by the amended text: the receiver sends executeMetaTransfer and is paid the tokens (checks recv, transferfrom), so it can call the payer's wallet first.

### History

- 2026-12-19: reported by study ecrecover-caller-census.
- 2026-12-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #5009: re-judged under the owner's sender ruling: the receiver sends and is paid the tokens; covered, moves to fixed/.
