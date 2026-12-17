---
id: shit-6a2571da-signed-shortcut-lost
format: 2
title: Shit holders whose accounts take real code lose relayed calls
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the relayed way, and only by moving its account to real code; direct calls still
  work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6a2571da2307818c293912a71393203549ab5a0c'
  name: Shit
  code: verified
  code_url: https://etherscan.io/address/0x6a2571da2307818c293912a71393203549ab5a0c#code
  copies: 1
  upgradeable: 'no'
  admin: '0x1ac0eee3c9485590aa9bf9ce8f438a6195fe1a85'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to make their calls from their own account, or keep an EIP-7702 delegation, before that account
  takes real code.
evidence_level: source
checks:
- id: code-here
  code: '0x6a2571da2307818c293912a71393203549ab5a0c'
  is: contract
  bytes: 17583
  says: the code runs at this address; it is not a proxy
  for:
  - notes
- id: exec-sel
  selector: '0x6a2571da2307818c293912a71393203549ab5a0c'
  fn: executeMetaTransaction(address,bytes,bytes32,bytes32,uint8)
  says: the relayed-call entry point is in the runtime code
  for:
  - what
- id: exec
  source: '0x6a2571da2307818c293912a71393203549ab5a0c'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  line: 33
  has: function executeMetaTransaction(
  says: the relay entry point takes a user, calldata and an ECDSA signature
  for:
  - evidence-1
  - what
- id: require-verify
  source: '0x6a2571da2307818c293912a71393203549ab5a0c'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 46
  - 49
  has: verify(userAddress, metaTx, sigR, sigS, sigV)
  says: the relay runs only if the signature verifies for the named user
  for:
  - evidence-1
  - what
- id: typehash
  source: '0x6a2571da2307818c293912a71393203549ab5a0c'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 10
  - 14
  has: MetaTransaction(uint256 nonce,address from,bytes functionSignature)
  says: the signed message names the user, so a relayer cannot substitute another address
  for:
  - evidence-1
  - what
- id: ecrecover
  source: '0x6a2571da2307818c293912a71393203549ab5a0c'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 97
  - 104
  has: signer == ecrecover(
  says: verify recovers the signer with ecrecover and requires it to be the named user
  for:
  - action
  - evidence-1
  - justification
  - what
- id: append
  source: '0x6a2571da2307818c293912a71393203549ab5a0c'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 61
  - 63
  has: abi.encodePacked(functionSignature, userAddress)
  says: the relay calls the contract itself with the user's address appended
  for:
  - evidence-2
  - what
- id: ctx-self
  source: '0x6a2571da2307818c293912a71393203549ab5a0c'
  file: contracts/common/meta-transactions/ContentMixin.sol
  lines:
  - 11
  - 20
  has: sender := and( mload(add(array, index)), 0xffffffffffffffffffffffffffffffffffffffff )
  says: in that self-call the contract takes the caller from the last 20 bytes of calldata
  for:
  - evidence-2
  - what
- id: ctx-direct
  source: '0x6a2571da2307818c293912a71393203549ab5a0c'
  file: contracts/common/meta-transactions/ContentMixin.sol
  line: 22
  has: sender = payable(msg.sender);
  says: a direct call uses the caller as the sender
  for:
  - action
  - evidence-3
  - justification
  - what
- id: wired
  source: '0x6a2571da2307818c293912a71393203549ab5a0c'
  file: contracts/ERC721Tradable.sol
  lines:
  - 87
  - 94
  has: return ContextMixin.msgSender();
  says: the token reads its caller through that branch, so its functions act for the address in the call
  for:
  - evidence-2
  - what
- id: approve-src
  source: '0x6a2571da2307818c293912a71393203549ab5a0c'
  file: openzeppelin-solidity/contracts/token/ERC721/ERC721.sol
  lines:
  - 111
  - 121
  has: _msgSender() == owner || isApprovedForAll(owner, _msgSender())
  says: approve lets the token's owner approve a spender, checked on _msgSender
  for:
  - action
  - evidence-3
  - justification
  - what
- id: transfer-src
  source: '0x6a2571da2307818c293912a71393203549ab5a0c'
  file: openzeppelin-solidity/contracts/token/ERC721/ERC721.sol
  line: 158
  has: require(_isApprovedOrOwner(_msgSender(), tokenId)
  says: transferFrom acts for _msgSender, which is the signer in a relayed call
  for:
  - action
  - evidence-3
  - justification
  - what
- id: owner-or-approved
  source: '0x6a2571da2307818c293912a71393203549ab5a0c'
  file: openzeppelin-solidity/contracts/token/ERC721/ERC721.sol
  lines:
  - 234
  - 238
  has: spender == owner || getApproved(tokenId) == spender || isApprovedForAll(owner, spender)
  says: transferFrom accepts the token's owner before any approval lookup
  for:
  - action
  - evidence-3
  - justification
  - what
- id: no-1271
  selector: '0x6a2571da2307818c293912a71393203549ab5a0c'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: no ERC-1271 check stands beside the recovery
  for:
  - justification
  - what
- id: no-1271-legacy
  selector: '0x6a2571da2307818c293912a71393203549ab5a0c'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the legacy ERC-1271 interface is absent too
  for:
  - justification
  - what
- id: supply
  call: '0x6a2571da2307818c293912a71393203549ab5a0c'
  fn: totalSupply()(uint256)
  is: '100'
  says: 100 tokens are minted, so the collection is in use
  for:
  - what
- id: max-supply
  call: '0x6a2571da2307818c293912a71393203549ab5a0c'
  fn: maxSupply()(uint256)
  is: '100'
  says: the supply cap is 100
  for:
  - what
- id: mint-cap
  source: '0x6a2571da2307818c293912a71393203549ab5a0c'
  file: contracts/Shit.sol
  lines:
  - 31
  - 34
  has: require(totalSupply() < maxSupply(), "Reached max supply.")
  says: mint refuses once the supply reaches the cap
  for:
  - what
- id: relay-ok
  call: '0x6a2571da2307818c293912a71393203549ab5a0c'
  data: '0x0c53c51c000000000000000000000000c7e4ce58aa7bddef0a68bc2496c161883f3791eb00000000000000000000000000000000000000000000000000000000000000a09f0b0b334c8035bcc3dcbda3a43b993c3abc48d2aa7329828dff35260946007165e52969334f236fa63f5e7802442c060e8ff29fa560ff3e7c70b5acc3736271000000000000000000000000000000000000000000000000000000000000001b0000000000000000000000000000000000000000000000000000000000000044095ea7b3000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  override:
    '0x6a2571da2307818c293912a71393203549ab5a0c':
      stateDiff:
        '0xe90b7bceb6e7df5418fb78d8ee546e97c83a08bbccc01a0644d599ccd2a7c2e0': '0x000000000000000000000000c7e4ce58aa7bddef0a68bc2496c161883f3791eb'
  is: '0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  says: a relayed approve with a fresh account's signature succeeds when that account owns the token
  for:
  - evidence-3
  - what
- id: relay-bad
  call: '0x6a2571da2307818c293912a71393203549ab5a0c'
  data: '0x0c53c51c000000000000000000000000333333333333333333333333333333333333333300000000000000000000000000000000000000000000000000000000000000a09f0b0b334c8035bcc3dcbda3a43b993c3abc48d2aa7329828dff35260946007165e52969334f236fa63f5e7802442c060e8ff29fa560ff3e7c70b5acc3736271000000000000000000000000000000000000000000000000000000000000001b0000000000000000000000000000000000000000000000000000000000000044095ea7b3000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  override:
    '0x6a2571da2307818c293912a71393203549ab5a0c':
      stateDiff:
        '0xe90b7bceb6e7df5418fb78d8ee546e97c83a08bbccc01a0644d599ccd2a7c2e0': '0x000000000000000000000000c7e4ce58aa7bddef0a68bc2496c161883f3791eb'
  reverts_with: Signer and signature do not match
  says: the same relayed call with another user address reverts
  for:
  - what
- id: relay-no-owner
  call: '0x6a2571da2307818c293912a71393203549ab5a0c'
  data: '0x0c53c51c000000000000000000000000c7e4ce58aa7bddef0a68bc2496c161883f3791eb00000000000000000000000000000000000000000000000000000000000000a09f0b0b334c8035bcc3dcbda3a43b993c3abc48d2aa7329828dff35260946007165e52969334f236fa63f5e7802442c060e8ff29fa560ff3e7c70b5acc3736271000000000000000000000000000000000000000000000000000000000000001b0000000000000000000000000000000000000000000000000000000000000044095ea7b3000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: Function call not successful
  says: without owning the token, the signer's relayed approve fails, so the call acts for the signer
  for:
  - evidence-3
- id: direct
  call: '0x6a2571da2307818c293912a71393203549ab5a0c'
  data: '0x095ea7b3000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001'
  from: '0xc7e4CE58Aa7BddEf0a68BC2496c161883F3791eB'
  override:
    '0x6a2571da2307818c293912a71393203549ab5a0c':
      stateDiff:
        '0xe90b7bceb6e7df5418fb78d8ee546e97c83a08bbccc01a0644d599ccd2a7c2e0': '0x000000000000000000000000c7e4ce58aa7bddef0a68bc2496c161883f3791eb'
  is: 0x
  says: called by the account itself, the same approve succeeds with no signature
  for:
  - action
  - evidence-3
  - justification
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
- who: r-6a2571da, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-153, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Shit at 0x6a2571da is a 17,583-byte ERC-20 (not a proxy) with supply 100 of maxSupply 100 (mint closed):
    executeMetaTransaction recovers userAddress with ecrecover and requires the signature to match, then self-calls
    with the user appended so msgSender reads it, beside direct approve/transferFrom from the holder. No ERC-1271
    selector; the only ecrecover is verify. A signer whose account takes real code loses the relayed call only;
    the direct call stays and an EIP-7702 delegation keeps it. Holds 0 ETH. Migration notice PQ-19 INFORMATIONAL,
    liveness; refuter agreed.'
- who: "reader-153"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeMetaTransaction recovers the user with ecrecover and requires it to match, no ERC-1271, beside direct approve/transferFrom; supply 100 of 100 at the block."
  claims: "32624336fe85d20a4610823ab16ab269d65e9f3242b1d95d0f5430b0fee4222b"
related: []
---

## What happens

Shit relays a holder's call: a holder signs and the call runs as that holder. Minting is closed at the block: 100 tokens minted of a cap of 100. An account that takes real code loses only the signed route; the holder's own transfer and approve calls still work, and an EIP-7702 delegation keeps it.

## Evidence

- [NativeMetaTransaction](https://etherscan.io/address/0x6a2571da2307818c293912a71393203549ab5a0c#code) recovers the signer with ecrecover and requires it to be the user named in the call.
- [The relay](https://etherscan.io/address/0x6a2571da2307818c293912a71393203549ab5a0c#code) appends the user's address to the call and reads it as the caller, so the call runs as that user.
- [approve](https://etherscan.io/address/0x6a2571da2307818c293912a71393203549ab5a0c#code) and transferFrom act for the caller: relayed, they act for the signer; called by the account, they do the same.

## Reviewer notes

### Mechanism

executeMetaTransaction (NativeMetaTransaction.sol, 33-67) builds MetaTransaction(nonces[userAddress], userAddress, functionSignature), requires verify(...) (46-49), bumps the nonce (52) and calls the contract itself with abi.encodePacked(functionSignature, userAddress) (61-63). verify (89-105) compares the user with ecrecover of the EIP-712 hash of the nonce, the user and the call; the type hash covers `from` (10-14). In that self-call msg.sender is the contract, so _msgSender (ContentMixin.sol, 11-23, wired at ERC721Tradable.sol, 87-94) returns the last 20 bytes of calldata, the user; a direct call returns msg.sender (ContentMixin.sol, 22). approve requires _msgSender() == owner or operator approval (ERC721.sol, 111-121) and transferFrom requires _isApprovedOrOwner(_msgSender(), tokenId) (ERC721.sol, 158); both work when the holder calls directly. Under EIP-8151 ecrecover returns nothing for an account with real code, so the comparison fails and the relay reverts 'Signer and signature do not match'; an EIP-7702 delegation still recovers. totalSupply and maxSupply are 100 at the block, so mint is closed; the collection is in use.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with real code: neither isValidSignature selector is in the deployed code, and the relay has no branch that asks the signer's account.
- Ruled out: a second signed function: ecrecover appears once in the source (line 99); no permit and no other recovery.
- Ruled out: a fixed recovery gas amount: the recovery is a plain ecrecover with the call's own gas, so nothing fails for everyone under the change.
- Ruled out: an unused address: 100 tokens are minted (totalSupply 100 of maxSupply 100), so it is in use here; the dossier lists one address on this code.
- Ruled out: a closed path: executeMetaTransaction has no pause, flag or cap; a relayed approve with a fresh signature succeeds in the read, and a tampered one reverts 'Signer and signature do not match'.
- Ruled out: a signature another party holds and the contract re-checks later: the recovery, the nonce and the call happen in one transaction (46-63), so nothing is re-checked on chain.
- Ruled out: a replay or trace lead: the dossier lists no replay, no recovered signer and no traced transaction for this row.
- Ruled out: a running mint or a gas finding: totalSupply equals maxSupply at the block, so the card speaks of transfers and approvals; no replay fails under the change.
- Ruled out: operator approval through isApprovedForAll: not relied on; the card rests on the holder's own approve and transferFrom, which do not reach it.
- Ruled out: the relayed and direct approve reads are hypothetical only in the state they give the signer (token 1, by state override); other reads are the chain's own.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
