---
id: pendlemidassy-b3538aab-signed-shortcut-lost
format: 2
title: SY-mTBILL permit stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit, and approve stays open to it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb3538aab6a46572b118692a05915582857d6bc17'
  name: PendleMidasSY
  project: pendle
  code: verified
  code_url: https://etherscan.io/address/0x92440f0a85a7419c23e6dc71016f8b5bea1c3fb5#code
  proxy_of: '0x92440f0a85a7419c23e6dc71016f8b5bea1c3fb5'
  copies: 1
  upgradeable: 'yes'
  admin: '0xa28c08f165116587d4f3e708743b4dee155c5e64'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell holders whose accounts take real code to call approve directly; permit stops for them, an EIP-7702
  delegation keeps it.
evidence_level: source
checks:
- id: permit-recover
  source: '0x92440f0a85a7419c23e6dc71016f8b5bea1c3fb5'
  file: contracts/sy/contracts/core/erc20/PendleERC20PermitUpg.sol
  lines:
  - 51
  - 52
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit recovers the signer with ECDSA and requires it to equal the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0x92440f0a85a7419c23e6dc71016f8b5bea1c3fb5'
  file: contracts/sy/contracts/core/erc20/PendleERC20PermitUpg.sol
  line: 54
  has: _approve(owner, spender, value);
  says: a valid permit sets the owner's allowance for the spender
  for:
  - evidence-1
  - what
- id: ecrecover
  source: '0x92440f0a85a7419c23e6dc71016f8b5bea1c3fb5'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover precompile; a zero result reverts
  for:
  - action
  - justification
  - what
- id: approve-direct
  source: '0x92440f0a85a7419c23e6dc71016f8b5bea1c3fb5'
  file: contracts/sy/contracts/core/erc20/PendleERC20Upg.sol
  lines:
  - 144
  - 147
  has: _approve(owner, spender, amount);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: deposit-mint
  source: '0x92440f0a85a7419c23e6dc71016f8b5bea1c3fb5'
  file: contracts/sy/contracts/core/StandardizedYield/SYBaseUpg.sol
  lines:
  - 46
  - 62
  has: _mint(receiver, amountSharesOut);
  says: deposits take the depositor's tokens and mint shares to the receiver
  for:
  - what
  - whose
- id: pause-gate
  source: '0x92440f0a85a7419c23e6dc71016f8b5bea1c3fb5'
  file: contracts/sy/contracts/core/StandardizedYield/SYBaseUpg.sol
  line: 178
  has: function _beforeTokenTransfer(address, address, uint256) internal virtual override whenNotPaused {}
  says: the pause gates only token movements, not approve
  for:
  - notes
- id: team
  source: '0x92440f0a85a7419c23e6dc71016f8b5bea1c3fb5'
  file: contracts/sy/contracts/core/StandardizedYield/implementations/Midas/PendleMidasSY.sol
  line: 10
  has: contract PendleMidasSY is SYBaseUpg {
  says: the verified contract is Pendle's SY adapter for Midas
  for:
  - project
  - what
- id: yield-token
  call: '0xb3538aab6a46572b118692a05915582857d6bc17'
  fn: yieldToken()(address)
  is: '0xdd629e5241cbc5919847783e6c96b2de4754e438'
  says: the token's yield token is mTBILL
  for:
  - what
  - whose
- id: yield-symbol
  call: '0xdd629e5241cbc5919847783e6c96b2de4754e438'
  fn: symbol()(string)
  is: mTBILL
  says: the yield token's symbol is mTBILL
  for:
  - notes
- id: name
  call: '0xb3538aab6a46572b118692a05915582857d6bc17'
  fn: name()(string)
  is: SY Midas US Treasury Bill Token
  says: the token's name at the block
  for:
  - notes
- id: symbol
  call: '0xb3538aab6a46572b118692a05915582857d6bc17'
  fn: symbol()(string)
  is: SY-mTBILL
  says: the token's symbol at the block
  for:
  - notes
- id: supply
  call: '0xb3538aab6a46572b118692a05915582857d6bc17'
  fn: totalSupply()(uint256)
  is: '143354781592630337036'
  says: 143.35 shares are outstanding at the block
  for:
  - whose
- id: backing
  call: '0xdd629e5241cbc5919847783e6c96b2de4754e438'
  fn: balanceOf(address)(uint256)
  args:
  - '0xb3538aab6a46572b118692a05915582857d6bc17'
  is: '143354781592630337036'
  says: 'the mTBILL held equals the shares outstanding: it backs the holders'' shares'
  for:
  - whose
- id: not-paused
  call: '0xb3538aab6a46572b118692a05915582857d6bc17'
  fn: paused()(bool)
  is: 'false'
  says: the token is not paused at the block
  for:
  - notes
- id: owner
  call: '0xb3538aab6a46572b118692a05915582857d6bc17'
  fn: owner()(address)
  is: '0x2ad631f72fb16d91c4953a7f4260a97c2fe2f31e'
  says: the token's owner at the block
  for:
  - notes
- id: owner-code
  code: '0x2ad631f72fb16d91c4953a7f4260a97c2fe2f31e'
  is: contract
  says: the owner is a contract
  for:
  - notes
- id: no-1271
  bytecode: '0x92440f0a85a7419c23e6dc71016f8b5bea1c3fb5'
  has: 1626ba7e
  absent: true
  says: the implementation's runtime code has no ERC-1271 selector
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0x92440f0a85a7419c23e6dc71016f8b5bea1c3fb5'
  has: 20c13b0b
  absent: true
  says: the implementation's runtime code has no legacy ERC-1271 selector
  for:
  - notes
- id: permit-sel
  selector: '0x92440f0a85a7419c23e6dc71016f8b5bea1c3fb5'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: permit is in the implementation's deployed code
  for:
  - notes
- id: approve-sel
  selector: '0x92440f0a85a7419c23e6dc71016f8b5bea1c3fb5'
  fn: approve(address,uint256)
  says: approve is in the implementation's deployed code
  for:
  - notes
- id: impl-slot
  storage: '0xb3538aab6a46572b118692a05915582857d6bc17'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000092440f0a85a7419c23e6dc71016f8b5bea1c3fb5'
  says: the proxy runs implementation 0x92440f0a at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-b3538aab, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-61, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Pendle SY-mTBILL proxy (PendleMidasSY at 0x92440f0a): permit accepts only an ECDSA signature from
    the owner, no ERC-1271; approve stays open and neither is paused. Holds 143.35 mTBILL equal to shares outstanding,
    so users'' money. INFORMATIONAL PQ-19. Refuter agreed; no corrections.'
- who: "reader-61"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit requires ECDSA.recover (ecrecover) signer == owner (PendleERC20PermitUpg.sol:51-52), approve sets msg.sender's allowance directly (PendleERC20Upg.sol:144-147); no ERC-1271, not paused"
  claims: "2df723da320de9094d71a0f5ddcf24680bf785f2114cddd2ccbd84200d9ee5ca"
related: []
---

## What happens

This Pendle token wraps Midas mTBILL and lets a holder approve a spender with an ECDSA-signed permit or by calling approve itself. A holder whose account takes real code can no longer use permit; approve still works, and an EIP-7702 delegation keeps permit working.

## Evidence

- [permit](https://etherscan.io/address/0x92440f0a85a7419c23e6dc71016f8b5bea1c3fb5#code) requires the ECDSA-recovered signer to equal the owner; approve sets the caller's allowance with no signature.

## Reviewer notes

### Mechanism

The address is a transparent proxy whose implementation 0x92440f0a runs PendleMidasSY. permit (PendleERC20PermitUpg.sol lines 36-55) hashes the EIP-712 Permit struct with the owner's nonce, recovers the signer with OpenZeppelin ECDSA.recover (ecrecover at ECDSA.sol line 139; a zero result reverts) and requires it to equal the owner named in the call, then calls _approve(owner, spender, value). Under EIP-8151 the recovery returns nothing for an owner whose account has real code, so permit reverts for that owner; an EIP-7702 delegation still recovers. approve (PendleERC20Upg.sol lines 144-148) sets the allowance of msg.sender with no signature, so the same act stays open by a direct call. The token is SY Midas US Treasury Bill Token (SY-mTBILL): deposit (SYBaseUpg.sol lines 46-62) takes the depositor's tokens and mints shares to the receiver. At the block it holds 143.35 mTBILL, equal to its 143.35 shares outstanding, so the mTBILL backs the holders' shares. The owner 0x2ad631f7 (a contract) can pause, which only gates token movements (_beforeTokenTransfer, SYBaseUpg.sol line 178), not approve or permit; paused() is false at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an owner with code: permit calls only ECDSA.recover, and neither ERC-1271 selector (0x1626ba7e, 0x20c13b0b) is in the implementation's runtime code.
- Ruled out: a fixed gas amount on the recovery: Solidity's ecrecover forwards all gas, so nothing breaks with nobody migrating.
- Ruled out: a pause that closes permit or approve: the pause sits in _beforeTokenTransfer, which approve and permit do not call, and paused() is false at the block.
- Ruled out: an unused address: the proxy is initialized (name and symbol answer) and has 143.35 shares outstanding backed by mTBILL it holds.
- Ruled out: the value of $0 from the tool: mTBILL is not among the priced tokens; the holding is stated as an mTBILL amount only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
