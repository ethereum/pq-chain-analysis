---
id: paelin-bc3dba92-signed-shortcut-lost
format: 2
title: picoAELIN permit stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit; approve by direct call stays open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbc3dba92c9bdbc6f6dac4881e596d82d1887aa69'
  name: pAelin
  code: verified
  code_url: https://etherscan.io/address/0xbc3dba92c9bdbc6f6dac4881e596d82d1887aa69#code
  copies: 1
  upgradeable: 'no'
  admin: '0x26bc5cf2269cac024b106856ad37a1439cadd731'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Approve spenders with a direct approve call, not permit, once a holder's account runs real code.
evidence_level: source
checks:
- id: permit
  source: '0xbc3dba92c9bdbc6f6dac4881e596d82d1887aa69'
  file: AUSD.sol
  lines:
  - 172
  - 175
  has: ecrecover(_getDigest(keccak256(abi.encode(PERMIT_SIGNATURE_HASH, owner_, spender, value, nonces[owner_]++,
    deadline))), v, r, s) ==
  says: permit recovers the signer with ecrecover and requires it to equal the holder
  for:
  - evidence-1
  - justification
  - what
- id: approve
  source: '0xbc3dba92c9bdbc6f6dac4881e596d82d1887aa69'
  file: AUSD.sol
  lines:
  - 142
  - 146
  has: allowance[msg.sender][spender] = amount;
  says: approve sets the caller's allowance by direct call, without a signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no1271
  selector: '0xbc3dba92c9bdbc6f6dac4881e596d82d1887aa69'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 isValidSignature
  for:
  - justification
  - what
- id: supply
  call: '0xbc3dba92c9bdbc6f6dac4881e596d82d1887aa69'
  fn: totalSupply()(uint256)
  args: []
  is: '0'
  says: no token has been minted at the block
  for:
  - what
- id: aelin
  call: '0xbc3dba92c9bdbc6f6dac4881e596d82d1887aa69'
  fn: aelin()(address)
  args: []
  is: '0x0000000000000000000000000000000000000000'
  says: the wrapped AELIN token is unset at the block
  for:
  - what
- id: mintfails
  call: '0xbc3dba92c9bdbc6f6dac4881e596d82d1887aa69'
  fn: mint(uint256)()
  args:
  - '1000000000'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts: true
  says: minting reverts at the block
  for:
  - what
- id: mint
  source: '0xbc3dba92c9bdbc6f6dac4881e596d82d1887aa69'
  file: AUSD.sol
  lines:
  - 242
  - 247
  has: aelin.transferFrom(msg.sender, address(this), amount/AELIN_SCALING);
  says: mint pulls AELIN from the caller through the stored aelin address
  for:
  - what
- id: init
  source: '0xbc3dba92c9bdbc6f6dac4881e596d82d1887aa69'
  file: AUSD.sol
  lines:
  - 236
  - 240
  has: function initialize(address _aelin) public onlyOwner {
  says: the owner can set the AELIN token once
  for:
  - what
- id: owner
  call: '0xbc3dba92c9bdbc6f6dac4881e596d82d1887aa69'
  fn: owner()(address)
  args: []
  is: '0x26bc5cf2269cac024b106856ad37a1439cadd731'
  says: the owner at the block
  for:
  - what
- id: ownercode
  code: '0x26bc5cf2269cac024b106856ad37a1439cadd731'
  is: delegation
  says: the owner is an account with an EIP-7702 delegation, not real code
  for:
  - what
- id: ownernonce
  nonce: '0x26bc5cf2269cac024b106856ad37a1439cadd731'
  min: 600
  says: the owner is an account that has sent transactions
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-bc3dba92, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-122, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: pAelin: ECDSA-only permit, direct approve stays; supply 0 but the live owner can still call initialize
    (simulated), so dormant INFORMATIONAL notice; refuter agrees'
- who: "reader-122"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, claude-sonnet-5-5: permit (AUSD.sol:172-176) requires ecrecover == owner_ with no ERC-1271; approve (142-146) is the direct twin; supply 0, aelin unset, mint reverts, live owner can initialize, so state is stated."
  claims: "2174e3ecfa2e86ffcd5dcfa9e1fe14d0020e48aa2b100c9751b9265dcfb5bb28"
related: []
---

## What happens

picoAELIN's permit lets a holder approve a spender by ECDSA signature. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working, and approve by direct call stays open. No token exists yet and the AELIN token it wraps is unset, so minting fails; the owner can set it.

## Evidence

- [permit](https://etherscan.io/address/0xbc3dba92c9bdbc6f6dac4881e596d82d1887aa69#code) recovers the signer with ecrecover and requires it to equal the holder; approve takes a direct call.

## Reviewer notes

### Mechanism

pAelin (AUSD.sol) is a plain ERC-20 with its own permit (lines 161-178): it recovers the EIP-712 signer with ecrecover and reverts unless it equals owner_; there is no ERC-1271 branch and the runtime code lacks the selector 0x1626ba7e. Under EIP-8151 the recovery returns nothing for an account with real code, so such a holder cannot use permit. approve (lines 142-146) sets the allowance for msg.sender with no signature. At the block totalSupply is 0 and aelin() is the zero address: mint (lines 242-247) calls aelin.transferFrom, which reverts on an address with no code, so nobody can mint. initialize (lines 236-240) is onlyOwner, sets aelin once and then clears owner. The owner 0x26bc5cf2... is an account with an EIP-7702 delegation and 600 transactions, so it can still initialize and open minting.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: permit has none (lines 172-175) and the runtime code lacks selector 0x1626ba7e
- Ruled out: breaks by itself: ecrecover is called through Solidity with all gas, no fixed gas amount; the dossier lists no replays
- Ruled out: path closed for good: supply is 0 and aelin is unset, but the live owner can call initialize, after which anyone can mint
- Ruled out: an implementation behind a proxy: the address is not a proxy and the dossier names no proxies or copies; it is the token itself

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
