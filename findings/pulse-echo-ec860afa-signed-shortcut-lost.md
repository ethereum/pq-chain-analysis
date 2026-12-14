---
id: pulse-echo-ec860afa-signed-shortcut-lost
format: 2
title: Pulse Echo holders whose accounts take real code lose permit approvals
status: confirmed
severity: INFORMATIONAL
justification: 'A notice: a holder loses permit only by moving its own account to real code, and approve stays open.'
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xec860afaae4d8a9314a0ee3ec539087057eafabf'
  name: Pulse_Echo
  code: verified
  code_url: https://etherscan.io/address/0xec860afaae4d8a9314a0ee3ec539087057eafabf#code
  copies: 2
  family: 76f4f9a3162348987d6483e7df243dab
  upgradeable: 'no'
  admin: '0xd34c08f9fbf3087bf81e20e5b319a5110649ebac'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that move their accounts to real code to approve by a direct call instead of permit.
evidence_level: source
checks:
- id: contract-name
  source: '0xec860afaae4d8a9314a0ee3ec539087057eafabf'
  file: Token.sol
  line: 25
  has: contract Pulse_Echo is ERC20, ERC20Burnable, Ownable2Step, ERC20Permit, Initializable {
  says: the verified contract is Pulse_Echo, an ERC20 token with permit
  for:
  - name
- id: token-name
  source: '0xec860afaae4d8a9314a0ee3ec539087057eafabf'
  file: Token.sol
  line: 50
  has: ERC20(unicode"Pulse Echo", unicode"PEC")
  says: the token is named Pulse Echo, symbol PEC
  for:
  - what
- id: supply-mint
  source: '0xec860afaae4d8a9314a0ee3ec539087057eafabf'
  file: Token.sol
  line: 60
  has: _mint(supplyRecipient, 1000000000000 * (10 ** decimals()) / 10);
  says: the constructor mints the supply at this address
  for:
  - notes
- id: permit-deadline
  source: '0xec860afaae4d8a9314a0ee3ec539087057eafabf'
  file: ERC20Permit.sol
  line: 53
  has: if (block.timestamp > deadline) {
  says: permit reverts past the signed deadline
  for:
  - what
- id: permit-nonce
  source: '0xec860afaae4d8a9314a0ee3ec539087057eafabf'
  file: ERC20Permit.sol
  line: 57
  has: bytes32 structHash = keccak256(abi.encode(PERMIT_TYPEHASH, owner, spender, value, _useNonce(owner), deadline));
  says: permit consumes the owner's next nonce
  for:
  - what
- id: permit-recover
  source: '0xec860afaae4d8a9314a0ee3ec539087057eafabf'
  file: ERC20Permit.sol
  line: 61
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - evidence-1
  - what
- id: permit-compare
  source: '0xec860afaae4d8a9314a0ee3ec539087057eafabf'
  file: ERC20Permit.sol
  lines:
  - 62
  - 63
  has: if (signer != owner) { revert ERC2612InvalidSigner(signer, owner);
  says: permit reverts unless the recovered address is the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0xec860afaae4d8a9314a0ee3ec539087057eafabf'
  file: ERC20Permit.sol
  line: 66
  has: _approve(owner, spender, value);
  says: a valid permit sets the owner's allowance
  for:
  - what
- id: ecrecover
  source: '0xec860afaae4d8a9314a0ee3ec539087057eafabf'
  file: ECDSA.sol
  line: 142
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls the ecrecover precompile
  for:
  - evidence-1
  - what
- id: approve-direct
  source: '0xec860afaae4d8a9314a0ee3ec539087057eafabf'
  file: ERC20.sol
  lines:
  - 132
  - 134
  has: function approve(address spender, uint256 value) public virtual returns (bool) { address owner = _msgSender();
    _approve(owner, spender, value);
  says: approve sets the caller's own allowance, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-guards
  source: '0xec860afaae4d8a9314a0ee3ec539087057eafabf'
  file: ERC20.sol
  lines:
  - 284
  - 291
  has: if (owner == address(0)) { revert ERC20InvalidApprover(address(0)); } if (spender == address(0)) { revert
    ERC20InvalidSpender(address(0)); } _allowances[owner][spender] = value;
  says: _approve rejects only zero addresses before it writes the allowance
  for:
  - evidence-2
  - what
- id: code
  code: '0xec860afaae4d8a9314a0ee3ec539087057eafabf'
  is: contract
  bytes: 7082
  says: the address holds the token's runtime code
  for:
  - notes
- id: sel-permit
  selector: '0xec860afaae4d8a9314a0ee3ec539087057eafabf'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the runtime code dispatches permit
  for:
  - what
- id: sel-approve
  selector: '0xec860afaae4d8a9314a0ee3ec539087057eafabf'
  fn: approve(address,uint256)
  says: the runtime code dispatches approve
  for:
  - what
- id: no-1271
  bytecode: '0xec860afaae4d8a9314a0ee3ec539087057eafabf'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 selector is not in the runtime code
  for:
  - evidence-1
- id: no-1271-shifted
  bytecode: '0xec860afaae4d8a9314a0ee3ec539087057eafabf'
  has: 0b135d3f
  absent: true
  says: nor is the ERC-1271 selector in its shifted compiled form
  for:
  - evidence-1
- id: supply
  call: '0xec860afaae4d8a9314a0ee3ec539087057eafabf'
  fn: totalSupply()(uint256)
  is: '100000000000000000000000000000'
  says: the token has a supply at the block, so the address is in use
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-ec860afa, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-96, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (confirmed): Pulse Echo holders whose accounts take
    real code lose permit approvals. The refuter agreed and the card check accepted. The name Pulse_Echo comes from
    the verified source, which replaces the old row''s name.'
- who: "reader-96"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers by ECDSA only and must equal owner (ERC20Permit.sol:61-63, no 1271 in code); approve sets caller's allowance directly (ERC20.sol:132-134); no guard on either"
  claims: "0310f1e7bb725a24ec6af99b4e448449f7449fac655e4412128f9d4f8fd385e1"
related: []
---

## What happens

Pulse Echo (PEC) is a token whose holders approve a spender by an ECDSA-signed permit or by calling approve. Permit checks only the deadline, the nonce and the signature: it is live. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps permit.

## Evidence

- [permit](https://eth.blockscout.com/address/0xec860afaae4d8a9314a0ee3ec539087057eafabf?tab=contract) recovers the signer with ECDSA and reverts unless it is the owner; it does not ask ERC-1271.
- [approve](https://eth.blockscout.com/address/0xec860afaae4d8a9314a0ee3ec539087057eafabf?tab=contract) sets the allowance of the caller itself, with no signature.

## Reviewer notes

### Mechanism

permit (ERC20Permit.sol, lines 44-67) reverts past the deadline, hashes the request with the owner's next nonce, recovers the signer with ECDSA.recover (ECDSA.sol, line 142: ecrecover) and reverts unless the signer is the owner named in the call; it then sets the allowance through _approve (ERC20.sol, lines 284-295), which only rejects zero addresses. approve (ERC20.sol, lines 132-136) sets the caller's own allowance by the same _approve, with no signature. The token contract (Token.sol) does not override permit or _approve; its trading flag sits in _update, which transfers use and approvals do not.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: permit compares the recovered address only (ERC20Permit.sol, lines 61-63), and neither the ERC-1271 selector nor its shifted form is in the runtime code.
- Ruled out: a state guard on permit (pause, flag, window): none on the path from permit to _approve; tradingEnabled is read only in _beforeTokenUpdate (Token.sol, lines 138-149), on transfers.
- Ruled out: an implementation used only behind proxies: the address is the token itself, not a proxy, and its constructor minted the supply here (Token.sol, line 60).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
