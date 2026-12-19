---
id: fiat-2d957955-signed-shortcut-lost
format: 2
title: 'Unused FIAT copy: holders whose accounts take real code lose permit'
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only permit, and only by moving its account to real code; the direct approve call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2d9579552cd679943cbbc23bddd9467840c98c75'
  name: FIAT
  code: verified
  code_url: https://etherscan.io/address/0x2d9579552cd679943cbbc23bddd9467840c98c75#code
  copies: 2
  family: 5969e3ade7f9bd32a520966f62b93c39
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell any future holders that permit stops once their account takes real code; a direct approve call keeps
  working.
evidence_level: source
checks:
- id: name
  source: '0x2d9579552cd679943cbbc23bddd9467840c98c75'
  file: FIAT.sol
  line: 1198
  has: constructor() Guarded() ERC20("Fixed Income Asset Token", "FIAT") ERC20Permit("Fixed Income Asset Token")
    {}
  says: the token is named Fixed Income Asset Token, symbol FIAT
  for:
  - what
- id: permit-fn
  source: '0x2d9579552cd679943cbbc23bddd9467840c98c75'
  file: FIAT.sol
  lines:
  - 1045
  - 1053
  has: function permit(
  says: permit is defined here, a public function with no modifier
  for:
  - notes
- id: deadline
  source: '0x2d9579552cd679943cbbc23bddd9467840c98c75'
  file: FIAT.sol
  line: 1054
  has: 'require(block.timestamp <= deadline, "ERC20Permit: expired deadline");'
  says: permit's time guard is the deadline the caller passes, not a stored window
  for:
  - notes
- id: nonce
  source: '0x2d9579552cd679943cbbc23bddd9467840c98c75'
  file: FIAT.sol
  line: 1056
  has: bytes32 structHash = keccak256(abi.encode(_PERMIT_TYPEHASH, owner, spender, value, _useNonce(owner), deadline));
  says: the signed message carries the owner's own nonce, which permit uses up
  for:
  - notes
- id: recover
  source: '0x2d9579552cd679943cbbc23bddd9467840c98c75'
  file: FIAT.sol
  line: 1060
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x2d9579552cd679943cbbc23bddd9467840c98c75'
  file: FIAT.sol
  line: 812
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover ends in a plain ecrecover call
  for:
  - evidence-1
  - what
- id: match
  source: '0x2d9579552cd679943cbbc23bddd9467840c98c75'
  file: FIAT.sol
  line: 1061
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered address must be the holder named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0x2d9579552cd679943cbbc23bddd9467840c98c75'
  file: FIAT.sol
  line: 1063
  has: _approve(owner, spender, value);
  says: a valid permit sets the holder's allowance for the spender
  for:
  - what
- id: approve-fn
  source: '0x2d9579552cd679943cbbc23bddd9467840c98c75'
  file: FIAT.sol
  line: 266
  has: function approve(address spender, uint256 amount) public virtual override returns (bool) {
  says: approve is a public function with no signature argument
  for:
  - evidence-2
  - what
- id: approve-caller
  source: '0x2d9579552cd679943cbbc23bddd9467840c98c75'
  file: FIAT.sol
  lines:
  - 267
  - 268
  has: address owner = _msgSender(); _approve(owner, spender, amount);
  says: approve sets the caller's own allowance, the same act as permit
  for:
  - action
  - evidence-2
  - justification
  - what
- id: msg-sender
  source: '0x2d9579552cd679943cbbc23bddd9467840c98c75'
  file: FIAT.sol
  line: 132
  has: return msg.sender;
  says: _msgSender is the direct caller
  for:
  - evidence-2
- id: mint-guard
  source: '0x2d9579552cd679943cbbc23bddd9467840c98c75'
  file: FIAT.sol
  line: 1206
  has: function mint(address to, uint256 amount) external override checkCaller {
  says: mint is open only to callers that pass checkCaller
  for:
  - evidence-3
  - what
- id: mint-body
  source: '0x2d9579552cd679943cbbc23bddd9467840c98c75'
  file: FIAT.sol
  line: 1207
  has: _mint(to, amount);
  says: mint creates tokens, and is the only caller of _mint in the source
  for:
  - notes
- id: check-caller
  source: '0x2d9579552cd679943cbbc23bddd9467840c98c75'
  file: FIAT.sol
  line: 1150
  has: if (canCall(msg.sig, msg.sender)) {
  says: checkCaller lets the call run when canCall is true for the function and the caller
  for:
  - evidence-3
  - what
- id: can-call
  source: '0x2d9579552cd679943cbbc23bddd9467840c98c75'
  file: FIAT.sol
  line: 1177
  has: return (_canCall[sig][who] || _canCall[ANY_SIG][who] || _canCall[sig][ANY_CALLER]);
  says: canCall is true for a right on that function, the ANY_SIG root right, or a grant to every caller
  for:
  - evidence-3
  - what
- id: allow-caller
  source: '0x2d9579552cd679943cbbc23bddd9467840c98c75'
  file: FIAT.sol
  lines:
  - 1159
  - 1160
  has: function allowCaller(bytes32 sig, address who) public override callerIsRoot { _canCall[sig][who] = true;
  says: an account with the root right can grant any right, the mint right included
  for:
  - notes
- id: root-only
  source: '0x2d9579552cd679943cbbc23bddd9467840c98c75'
  file: FIAT.sol
  line: 1144
  has: if (_canCall[ANY_SIG][msg.sender]) {
  says: callerIsRoot passes only accounts that hold the ANY_SIG right
  for:
  - notes
- id: supply
  call: '0x2d9579552cd679943cbbc23bddd9467840c98c75'
  fn: totalSupply()(uint256)
  is: '0'
  says: no tokens exist at this address at the block
  for:
  - evidence-3
  - what
- id: minter-key
  call: '0x2d9579552cd679943cbbc23bddd9467840c98c75'
  fn: canCall(bytes32,address)(bool)
  args:
  - '0x40c10f1900000000000000000000000000000000000000000000000000000000'
  - '0xf1a7da08f6cb83069817d2d8f6e55e4f2d6c0834'
  is: true
  says: 0xf1a7...0834 passes the caller check of mint(address,uint256), selector 0x40c10f19
  for:
  - evidence-3
  - what
- id: key-code
  code: '0xf1a7da08f6cb83069817d2d8f6e55e4f2d6c0834'
  is: empty
  says: '0xf1a7...0834 has no code: an externally owned account'
  for:
  - evidence-3
  - what
- id: minter-moneta
  call: '0x2d9579552cd679943cbbc23bddd9467840c98c75'
  fn: canCall(bytes32,address)(bool)
  args:
  - '0x40c10f1900000000000000000000000000000000000000000000000000000000'
  - '0xbcc7daa516af69f4a8d36fbda8863a125ec05de8'
  is: true
  says: 0xbcc7...5de8 also passes the caller check of mint
  for:
  - evidence-3
- id: mint-not-open
  call: '0x2d9579552cd679943cbbc23bddd9467840c98c75'
  fn: canCall(bytes32,address)(bool)
  args:
  - '0x40c10f1900000000000000000000000000000000000000000000000000000000'
  - '0xeb510d1503580c3997a055cb5a635e86f81c243a'
  is: false
  says: 'mint is not granted to every caller: the ANY_CALLER wildcard holds no mint right'
  for:
  - evidence-3
- id: no-1271
  bytecode: '0x2d9579552cd679943cbbc23bddd9467840c98c75'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x2d9579552cd679943cbbc23bddd9467840c98c75'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-sel
  selector: '0x2d9579552cd679943cbbc23bddd9467840c98c75'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the runtime code has the permit function
  for:
  - notes
- id: approve-sel
  selector: '0x2d9579552cd679943cbbc23bddd9467840c98c75'
  fn: approve(address,uint256)
  says: the runtime code has a direct approve
  for:
  - notes
- id: copy-in-use
  call: '0x586aa273f262909eef8fa02d90ab65f5015e0516'
  fn: totalSupply()(uint256)
  is: '4263665149300207947753'
  says: 'the later FIAT deployment has a supply at the block: it is the copy that was issued'
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-2d957955, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-75, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: An early deployment of the FIAT token that never issued a token. permit recovers the holder''s
    signature with ECDSA and requires the holder named, with no ERC-1271 path; approve is the direct twin. PQ-19,
    INFORMATIONAL (was LOW): a holder whose account takes real code would lose only permit. Dormant at the block:
    total supply is zero; the mint right is held by an account without code and by a minter contract, so tokens
    can still be issued here. The refuter tested ''retired copy'' against ''idle but usable'' and agreed that it
    keeps a card: a mint from that account runs at the block and the minter contract names this address. The later
    deployment 0x586aa273f262909eef8fa02d90ab65f5015e0516 has the supply and gets a row of its own. No team is named.
    No correction by the reader.'
- who: "reader-75"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit requires ECDSA.recover == owner (FIAT.sol 1060-1061) beside approve for msg.sender (266-268); totalSupply() 0 and canCall(mint) true for a code-less account back dormant, not closed."
  claims: "2cb70a0039d79d2ad8bd0ca2138c38ca11de11d6535913a8549155484ae0a880"
related: []
---

## What happens

This copy of the FIAT token lets a holder approve by an ECDSA-signed permit or by a direct approve call. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps working. No tokens exist here at the block; an externally owned account can still mint.

## Evidence

- [permit](https://etherscan.io/address/0x2d9579552cd679943cbbc23bddd9467840c98c75#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x2d9579552cd679943cbbc23bddd9467840c98c75#code) sets the caller's own allowance without a signature.
- The [token](https://etherscan.io/address/0x2d9579552cd679943cbbc23bddd9467840c98c75#readContract) has no supply; mint is limited to allowed callers, and at least two accounts hold that right, one of them externally owned.

## Reviewer notes

### Mechanism

permit (FIAT.sol, lines 1045-1064) requires block.timestamp <= deadline (1054), hashes the request with the owner's nonce (1056), recovers the signer with ECDSA.recover (1060, ecrecover on line 812) and requires it to equal owner (1061) before _approve(owner, spender, value) (1063). No stored flag, window or cap is on that path, and nothing calls the owner's account. approve (266-270) sets the allowance of msg.sender, so a holder whose account takes real code keeps the same act by a direct call; an EIP-7702 delegation still recovers. At block 26,438,999 totalSupply() is 0, so no holder can use permit today: the path is dormant. It is not closed: mint (1206) is behind checkCaller (1149-1153), which asks canCall (1177); canCall for the mint selector is true for 0xf1a7da08f6cb83069817d2d8f6e55e4f2d6c0834, an account with no code, and for 0xbcc7daa516af69f4a8d36fbda8863a125ec05de8, and false for the ANY_CALLER wildcard. An account with the ANY_SIG right can grant or revoke any right (allowCaller and blockCaller, 1159-1171).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: the path closed for good: no. The supply is 0, but mint is callable by 0xf1a7da08f6cb83069817d2d8f6e55e4f2d6c0834 (no code at the block, presumed a live key) and by 0xbcc7daa516af69f4a8d36fbda8863a125ec05de8. The path is dormant, not closed.
- Ruled out: an ERC-1271 path for holders with real code: permit calls only ECDSA.recover (line 1060), and neither isValidSignature selector is in the runtime code.
- Ruled out: another signed function: ECDSA.recover is called once in the source, in permit; there is no delegateBySig and no signed transfer.
- Ruled out: a pause or switch on permit: its guards are the deadline argument, the owner's nonce and the signer check (lines 1054-1061); no stored flag is read.
- Ruled out: a rated issue: ecrecover is a plain Solidity call that forwards all gas (line 812), and no signature is checked later on behalf of another party.
- Ruled out: this address being the FIAT token in use: no. The later deployment 0x586aa273f262909eef8fa02d90ab65f5015e0516 runs a copy of this code and has the supply at the block (its totalSupply() is 4263665149300207947753 base units); it is its own row, and this card is about the unissued copy only.
- Ruled out: a full list of who may mint: only the AllowCaller and BlockCaller logs give it; the card names the two accounts whose right was read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
