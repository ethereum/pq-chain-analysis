---
id: reformcoin-69d628a1-signed-shortcut-lost
format: 2
title: reformcoin holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its own account to real code; the direct call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x69d628a107470a11aefdfd45ddd8205ea97dba27'
  name: reformcoin
  code: verified
  code_url: https://etherscan.io/address/0x69d628a107470a11aefdfd45ddd8205ea97dba27#code
  copies: 8
  family: 465dbac096862f0fb6bf36e9da110845
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: permit-fn
  selector: '0x69d628a107470a11aefdfd45ddd8205ea97dba27'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x69d628a107470a11aefdfd45ddd8205ea97dba27'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - evidence-2
  - what
- id: permit-body
  source: '0x69d628a107470a11aefdfd45ddd8205ea97dba27'
  file: reformcoin.sol
  line: 1956
  has: function permit(
  says: permit is defined here
  for:
  - evidence-1
  - what
- id: recover
  source: '0x69d628a107470a11aefdfd45ddd8205ea97dba27'
  file: reformcoin.sol
  line: 1971
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x69d628a107470a11aefdfd45ddd8205ea97dba27'
  file: reformcoin.sol
  line: 1972
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit reverts unless the recovered address equals the holder named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: allowance
  source: '0x69d628a107470a11aefdfd45ddd8205ea97dba27'
  file: reformcoin.sol
  line: 1974
  has: _approve(owner, spender, value);
  says: on a match, permit sets that holder's allowance for the spender
  for:
  - evidence-1
  - what
- id: approve-body
  source: '0x69d628a107470a11aefdfd45ddd8205ea97dba27'
  file: reformcoin.sol
  lines:
  - 1641
  - 1643
  has: address owner = _msgSender();
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: allowance-write
  source: '0x69d628a107470a11aefdfd45ddd8205ea97dba27'
  file: reformcoin.sol
  line: 1837
  has: _allowances[owner][spender] = amount;
  says: the shared allowance write stores the amount for the owner and spender
  for:
  - evidence-2
- id: no-1271
  selector: '0x69d628a107470a11aefdfd45ddd8205ea97dba27'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  selector: '0x69d628a107470a11aefdfd45ddd8205ea97dba27'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code holds no legacy ERC-1271 selector
  for:
  - evidence-1
  - what
- id: no-delegatebysig
  selector: '0x69d628a107470a11aefdfd45ddd8205ea97dba27'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  absent: true
  says: the code has no delegateBySig function
  for:
  - notes
- id: permit-live
  call: '0x69d628a107470a11aefdfd45ddd8205ea97dba27'
  data: '0xd505accf00000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c80000000000000000000000003c44cdddb6a900fa2b585dd299e03d12fa4293bc0000000000000000000000000000000000000000000000000000000000000001ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001be93fb6e1ed4599c246b1dea8e476715839d58132650e14023a6d89f70277d49c7c479580ea718ec0f1dd91f592f5490db7b86b92b6e8259d26f142c0fa1d84f7'
  from: '0x0000000000000000000000000000000000000001'
  is: 0x
  says: a permit signed by the holder succeeds at the block from another caller
  for:
  - what
- id: permit-wrong-owner
  call: '0x69d628a107470a11aefdfd45ddd8205ea97dba27'
  data: '0xd505accf000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000003c44cdddb6a900fa2b585dd299e03d12fa4293bc0000000000000000000000000000000000000000000000000000000000000001ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001be93fb6e1ed4599c246b1dea8e476715839d58132650e14023a6d89f70277d49c7c479580ea718ec0f1dd91f592f5490db7b86b92b6e8259d26f142c0fa1d84f7'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: 'ERC20Permit: invalid signature'
  says: a permit whose signature recovers another address reverts with the invalid-signature error
  for:
  - what
- id: supply
  call: '0x69d628a107470a11aefdfd45ddd8205ea97dba27'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000000000'
  says: the token has a supply at this address at the block
  for:
  - evidence-3
  - what
- id: symbol
  call: '0x69d628a107470a11aefdfd45ddd8205ea97dba27'
  fn: symbol()(string)
  is: RSC
  says: the token's symbol is RSC
  for:
  - evidence-3
  - what
- id: paused
  call: '0x69d628a107470a11aefdfd45ddd8205ea97dba27'
  fn: paused()(bool)
  is: false
  says: transfers are not paused at the block
  for:
  - evidence-3
  - what
- id: delegation
  ref: https://github.com/ethereum/pq-chain-analysis/blob/f999cabf3d720fcdb0a7214ca070b458d113e423/studies/eip-8151-impact/README.md#L26-L28
  says: 'the study''s description of the change: the precompile still answers a 7702 delegation'
  for:
  - justification
  - what
- id: permit-header
  source: '0x69d628a107470a11aefdfd45ddd8205ea97dba27'
  file: reformcoin.sol
  line: 1964
  has: ) public virtual override {
  says: permit's function header carries no pause or role modifier
  for:
  - notes
- id: approve-header
  source: '0x69d628a107470a11aefdfd45ddd8205ea97dba27'
  file: reformcoin.sol
  line: 1641
  has: function approve(address spender, uint256 amount) public virtual override returns (bool) {
  says: approve's function header carries no pause or role modifier
  for:
  - notes
- id: pause-gate
  source: '0x69d628a107470a11aefdfd45ddd8205ea97dba27'
  file: reformcoin.sol
  lines:
  - 2090
  - 2093
  has: whenNotPaused
  says: whenNotPaused sits on the _beforeTokenTransfer transfer hook
  for:
  - notes
- id: recover-gas
  bytecode: '0x69d628a107470a11aefdfd45ddd8205ea97dba27'
  has: 5afa
  says: the runtime code's static call forwards all remaining gas to the recovery
  for:
  - notes
- id: ecrecover-line
  source: '0x69d628a107470a11aefdfd45ddd8205ea97dba27'
  file: reformcoin.sol
  line: 743
  has: address signer = ecrecover(hash, v, r, s);
  says: the ECDSA library calls the ecrecover builtin
  for:
  - notes
- id: not-proxy
  storage: '0x69d628a107470a11aefdfd45ddd8205ea97dba27'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: 'this address is not a proxy: its implementation slot is empty'
  for:
  - notes
- id: code-size
  code: '0x69d628a107470a11aefdfd45ddd8205ea97dba27'
  is: contract
  bytes: 14690
  says: this address holds 14,690 bytes of verified contract code
  for:
  - notes
- id: holder-balance
  call: '0x69d628a107470a11aefdfd45ddd8205ea97dba27'
  fn: balanceOf(address)(uint256)
  args:
  - '0x3ffbe23afe2be3b00e65d83daad903e3f2f57be6'
  is: '999999999999999999995612569390'
  says: one account holds almost all of the token supply at the block
  for:
  - notes
- id: holder-code
  code: '0x3ffbe23afe2be3b00e65d83daad903e3f2f57be6'
  is: delegation
  bytes: 23
  target: '0x0727ca41efc85f75cef26ee48f825893b4836786'
  says: the largest holder's account holds an EIP-7702 delegation at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-69d628a1, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-153, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: reformcoin at 0x69d628a1 is a directly deployed ERC-20 (14,690 bytes, empty EIP-1967 slot) with 1,000,000,000,000
    RSC in supply: permit recovers the signer with ECDSA.recover and requires signer == owner, with no ERC-1271
    path, beside direct approve that writes the caller''s own allowance. A holder whose account takes real code
    loses permit only; approve stays and an EIP-7702 delegation keeps permit. whenNotPaused gates only transfers,
    so permit and approve stay open; the seven other deployments of this code are separate copies. Migration notice
    PQ-19 INFORMATIONAL, liveness; refuter agreed.'
- who: "reader-153"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ECDSA.recover and requires signer == owner, no ERC-1271, beside direct approve; supply 1,000,000,000,000 RSC and not paused at the block."
  claims: "07ebe29e254265482d4e74aa8e3ee607e7c80a9c0752d6db5788b97be712b8b3"
related: []
---

## What happens

The reformcoin token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. The token has 1,000,000,000,000 RSC in supply, and transfers are not paused.

## Evidence

- [permit](https://etherscan.io/address/0x69d628a107470a11aefdfd45ddd8205ea97dba27#code) recovers the signer with ECDSA and requires it to equal the holder named in the call; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x69d628a107470a11aefdfd45ddd8205ea97dba27#code) sets the caller's own allowance without a signature.
- [The token](https://etherscan.io/address/0x69d628a107470a11aefdfd45ddd8205ea97dba27#readContract) has 1,000,000,000,000 RSC in supply and transfers are not paused.

## Reviewer notes

### Mechanism

permit (reformcoin.sol, lines 1956-1975) checks the deadline (line 1965), hashes the EIP-712 permit with the holder's nonce (lines 1967-1969), recovers the signer with ECDSA.recover (line 1971), reverts unless the signer equals the owner argument (line 1972), and sets the allowance with _approve(owner, spender, value) (line 1974). Under EIP-8151 the precompile returns nothing for an account with real code, so permit fails for that holder; an EIP-7702 delegation still recovers. approve (lines 1641-1645) calls _approve with msg.sender as owner and no signature, so a holder whose account takes real code sets the same allowance by a direct call. Neither permit nor approve has a pause or role modifier; pause gates only the _beforeTokenTransfer hook (lines 2090-2095). The runtime code holds neither ERC-1271 selector. At block 26,438,999 totalSupply is 1,000,000,000,000 RSC and paused() is false; the account 0x3ffbe23afe2be3b00e65d83daad903e3f2f57be6 holds almost the whole supply, with an EIP-7702 delegation at the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 8 addresses run this code.
- Ruled out: an ERC-1271 path for holders whose accounts have code: neither isValidSignature selector is in the runtime code (checks no-1271, no-1271-legacy), and permit never calls the holder's account.
- Ruled out: a second signed path: the only ECDSA.recover call outside the library is permit (line 1971); the source has no delegateBySig (check no-delegatebysig).
- Ruled out: a fixed gas amount on the recovery: the runtime code's one static call forwards all remaining gas (check recover-gas) and the ECDSA library calls the ecrecover builtin (line 743), so no fixed 3,000.
- Ruled out: a pause on permit: permit and approve carry no pause modifier (checks permit-header, approve-header); whenNotPaused sits on _beforeTokenTransfer (check pause-gate) and paused() is false (check paused).
- Ruled out: this address being implementation code or a retired copy: it is not a proxy (check not-proxy) and holds 14,690 bytes of a token contract with a constructor (check code-size); its own totalSupply is 1e30 (check supply) and the account 0x3ffbe23afe2be3b00e65d83daad903e3f2f57be6 holds almost all of it (check holder-balance), so the token exists and has a holder here; the 7 other deployments are separate direct copies not judged here.
- Ruled out: no replay is cited: the dossier holds no scan or replays for this address.
- Ruled out: a sender-gas-limits issue beside this notice: no failing transaction is on record here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
