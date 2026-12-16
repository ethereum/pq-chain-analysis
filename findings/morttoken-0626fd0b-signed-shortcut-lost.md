---
id: morttoken-0626fd0b-signed-shortcut-lost
format: 2
title: MORT holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0626fd0bd0f6ad1ec3bddc11d7f995fcdce4e49b'
  name: MortToken
  code: verified
  code_url: https://etherscan.io/address/0x0626fd0bd0f6ad1ec3bddc11d7f995fcdce4e49b#code
  copies: 4
  family: 23e5891a1701a5e221d878bdf072db5a
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: token-name
  call: '0x0626fd0bd0f6ad1ec3bddc11d7f995fcdce4e49b'
  fn: name()(string)
  is: Mortmain
  says: the token's name is Mortmain
  for:
  - what
- id: symbol
  call: '0x0626fd0bd0f6ad1ec3bddc11d7f995fcdce4e49b'
  fn: symbol()(string)
  is: MORT
  says: the token's symbol is MORT
  for:
  - evidence-3
  - what
- id: supply
  call: '0x0626fd0bd0f6ad1ec3bddc11d7f995fcdce4e49b'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000000'
  says: the token has a 1,000,000,000 MORT supply
  for:
  - evidence-3
  - what
- id: deployer
  call: '0x0626fd0bd0f6ad1ec3bddc11d7f995fcdce4e49b'
  fn: deployer()(address)
  is: '0xEe873c155aF2F45b6203292a48FEd490344b762E'
  says: the immutable deployer is 0xEe873c155aF2F45b6203292a48FEd490344b762E
  for:
  - evidence-3
  - what
- id: holder
  call: '0x0626fd0bd0f6ad1ec3bddc11d7f995fcdce4e49b'
  fn: balanceOf(address)(uint256)
  args:
  - '0xEe873c155aF2F45b6203292a48FEd490344b762E'
  is: '522097679834496280372364357'
  says: the deployer holds about 522.1 million MORT
  for:
  - evidence-3
  - what
- id: permit-fn
  selector: '0x0626fd0bd0f6ad1ec3bddc11d7f995fcdce4e49b'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x0626fd0bd0f6ad1ec3bddc11d7f995fcdce4e49b'
  file: lib/solady/src/tokens/ERC20.sol
  line: 448
  has: staticcall(gas(), 1, 0x00, 0x80, 0x20, 0x20)
  says: permit calls the ecrecover precompile and forwards all gas
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x0626fd0bd0f6ad1ec3bddc11d7f995fcdce4e49b'
  file: lib/solady/src/tokens/ERC20.sol
  line: 454
  has: if iszero(eq(mload(returndatasize()), owner))
  says: the recovered address must equal the holder named in the permit
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-fn
  selector: '0x0626fd0bd0f6ad1ec3bddc11d7f995fcdce4e49b'
  fn: approve(address,uint256)
  says: the code has a direct approve function
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-body
  source: '0x0626fd0bd0f6ad1ec3bddc11d7f995fcdce4e49b'
  file: lib/solady/src/tokens/ERC20.sol
  lines:
  - 186
  - 209
  has: mstore(0x00, caller())
  says: approve sets the allowance of the caller itself
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no1271
  bytecode: '0x0626fd0bd0f6ad1ec3bddc11d7f995fcdce4e49b'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: no1271-legacy
  bytecode: '0x0626fd0bd0f6ad1ec3bddc11d7f995fcdce4e49b'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: registry-zero
  call: '0x0626fd0bd0f6ad1ec3bddc11d7f995fcdce4e49b'
  fn: registry()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the registry is unset at the block
  for:
  - notes
- id: set-registry
  source: '0x0626fd0bd0f6ad1ec3bddc11d7f995fcdce4e49b'
  file: src/MortToken.sol
  lines:
  - 73
  - 79
  has: if (msg.sender != deployer) revert NotDeployer();
  says: setRegistry is callable only by the deployer and only sets the registry
  for:
  - notes
- id: hook
  source: '0x0626fd0bd0f6ad1ec3bddc11d7f995fcdce4e49b'
  file: src/MortToken.sol
  lines:
  - 87
  - 92
  has: if (address(r) != address(0))
  says: the transfer hook calls the registry only when it is set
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
- who: r-0626fd0b, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-133, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Refuter agreed; PQ-19 card: MortToken Solady ERC20 permit recovers with ecrecover and compares
    to owner, direct approve stays open; 1e9 supply with deployer holding 522.1M'
- who: "reader-133"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-run ok; permit uses ecrecover against owner with no ERC-1271 path and approve is direct; token supply and deployer holding match the card."
  claims: "9b4c08a6fbeccbc421652469ecf20148ccfd41e0a08aa658f44e63b52b68b822"
related: []
---

## What happens

Mortmain is an ERC-20 token with 1,000,000,000 MORT in supply; its deployer holds about 522.1 million MORT. A holder can approve a spender with an ECDSA-signed permit or by calling approve directly. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x0626fd0bd0f6ad1ec3bddc11d7f995fcdce4e49b#code) recovers the signer with the ecrecover precompile and requires it to equal the holder; the contract has no ERC-1271 path.
- [approve](https://etherscan.io/address/0x0626fd0bd0f6ad1ec3bddc11d7f995fcdce4e49b#code) sets the caller's own allowance without a signature.
- The [token](https://etherscan.io/address/0x0626fd0bd0f6ad1ec3bddc11d7f995fcdce4e49b#code) has 1,000,000,000 MORT in supply; its deployer holds about 522.1 million MORT.

## Reviewer notes

### Mechanism

MortToken inherits Solady's ERC20. permit(owner, spender, value, deadline, v, r, s) (lib/solady/src/tokens/ERC20.sol, lines 389-469) builds the EIP-712 digest, calls the ecrecover precompile at address 1 with staticcall(gas(), 1, ...) (line 448), forwarding all gas, and reverts InvalidPermit unless the returned address equals owner (line 454); it then increments the nonce and stores the allowance. approve(spender, amount) (line 186) stores the caller's own allowance directly, reading caller() (line 202). Neither path calls the holder's account: no ERC-1271 selector is present. Under EIP-8151 the recovery returns no address when owner has real code, so permit reverts; an EIP-7702 delegation still recovers, and approve stays open. The registry is unset at the block (registry() returns zero), so _afterTokenTransfer calls nothing; setRegistry is callable once by the immutable deployer (MortToken.sol lines 73-79) and does not touch permit.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 path for a holder with code: neither isValidSignature selector is in the runtime code, and the source of permit and approve never calls the holder.
- Ruled out: a fixed gas amount: permit forwards all gas to the precompile (line 448), so nothing fails with nobody migrating; the dossier has no replay of this contract.
- Ruled out: another signed function: the verified source has one staticcall to address 1, inside permit; no other function recovers a signature.
- Ruled out: an unused copy: totalSupply() is 1,000,000,000 MORT at this address and the deployer holds about 522.1 million MORT, so the token is in use.
- Ruled out: a setter or hook that gates permit: registry is unset at the block, setRegistry only sets it and is restricted to the immutable deployer, and the transfer hook only calls the registry when set; permit does not read either.
- Ruled out: copies: 3 other addresses run the same code; this card is about this address alone.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
