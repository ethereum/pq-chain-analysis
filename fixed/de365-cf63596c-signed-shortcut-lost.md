---
id: de365-cf63596c-signed-shortcut-lost
format: 2
title: De365 holders whose accounts take real code lose permit and signed transfers
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed ways, and only by moving its own account to real code; approve and
  transfer still work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcf63596ca18d7e04f8d4ddc2ec5a9c860b0ad65f'
  name: De365
  code: verified
  code_url: https://etherscan.io/address/0xcf63596ca18d7e04f8d4ddc2ec5a9c860b0ad65f#code
  copies: 1
  upgradeable: 'no'
  admin: '0x25eeb75fb60c7700fcfd6047bc4467c476753d04'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Ask the holder of the whole D3 supply to use approve and transfer once its account takes real code; permit
  and signed transfers stop.
evidence_level: source
checks:
- id: token-name
  call: '0xcf63596ca18d7e04f8d4ddc2ec5a9c860b0ad65f'
  fn: name()(string)
  is: De365
  says: the token's name is De365
  for:
  - name
  - what
- id: token-symbol
  call: '0xcf63596ca18d7e04f8d4ddc2ec5a9c860b0ad65f'
  fn: symbol()(string)
  is: D3
  says: the token's symbol is D3
  for:
  - what
- id: decimals8
  call: '0xcf63596ca18d7e04f8d4ddc2ec5a9c860b0ad65f'
  fn: decimals()(uint8)
  is: 8
  says: 8 decimals, so the 1e19 raw supply is 100 billion D3
  for:
  - evidence-3
  - what
- id: supply
  call: '0xcf63596ca18d7e04f8d4ddc2ec5a9c860b0ad65f'
  fn: totalSupply()(uint256)
  is: 10000000000000000000
  says: the supply is 1e19 raw units
  for:
  - evidence-3
  - what
- id: owner-addr
  call: '0xcf63596ca18d7e04f8d4ddc2ec5a9c860b0ad65f'
  fn: owner()(address)
  is: '0x25eeb75fb60c7700fcfd6047bc4467c476753d04'
  says: the token's owner is this address
  for:
  - evidence-3
  - what
- id: owner-balance
  call: '0xcf63596ca18d7e04f8d4ddc2ec5a9c860b0ad65f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x25eeb75fb60c7700fcfd6047bc4467c476753d04'
  is: 10000000000000000000
  says: the owner address holds the whole supply, so it is the only holder
  for:
  - action
  - evidence-3
  - what
- id: owner-no-code
  code: '0x25eeb75fb60c7700fcfd6047bc4467c476753d04'
  is: empty
  says: the owner address has no code
  for:
  - evidence-3
- id: sel-permit
  selector: '0xcf63596ca18d7e04f8d4ddc2ec5a9c860b0ad65f'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has permit
  for:
  - evidence-1
  - what
- id: sel-transfer-auth
  selector: '0xcf63596ca18d7e04f8d4ddc2ec5a9c860b0ad65f'
  fn: transferWithAuthorization(address,address,uint256,uint256,uint256,bytes32,uint8,bytes32,bytes32)
  says: the code has transferWithAuthorization
  for:
  - evidence-1
  - what
- id: sel-receive-auth
  selector: '0xcf63596ca18d7e04f8d4ddc2ec5a9c860b0ad65f'
  fn: receiveWithAuthorization(address,address,uint256,uint256,uint256,bytes32,uint8,bytes32,bytes32)
  says: the code has receiveWithAuthorization
  for:
  - evidence-1
  - what
- id: sel-cancel-auth
  selector: '0xcf63596ca18d7e04f8d4ddc2ec5a9c860b0ad65f'
  fn: cancelAuthorization(address,bytes32,uint8,bytes32,bytes32)
  says: the code has cancelAuthorization
  for:
  - evidence-1
  - what
- id: recover-permit
  source: '0xcf63596ca18d7e04f8d4ddc2ec5a9c860b0ad65f'
  file: D3TokenV2.sol
  lines:
  - 1838
  - 1841
  has: EIP712.recover(DOMAIN_SEPARATOR, v, r, s, data) == owner
  says: permit accepts a signature only when it recovers to the holder named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover-transfer
  source: '0xcf63596ca18d7e04f8d4ddc2ec5a9c860b0ad65f'
  file: D3TokenV2.sol
  lines:
  - 1627
  - 1631
  has: EIP712.recover(DOMAIN_SEPARATOR, v, r, s, data) == from
  says: transferWithAuthorization requires the recovery to equal the paying holder
  for:
  - evidence-1
  - what
- id: recover-receive
  source: '0xcf63596ca18d7e04f8d4ddc2ec5a9c860b0ad65f'
  file: D3TokenV2.sol
  lines:
  - 1673
  - 1677
  has: EIP712.recover(DOMAIN_SEPARATOR, v, r, s, data) == from
  says: receiveWithAuthorization requires the recovery to equal the paying holder
  for:
  - evidence-1
  - what
- id: recover-cancel
  source: '0xcf63596ca18d7e04f8d4ddc2ec5a9c860b0ad65f'
  file: D3TokenV2.sol
  lines:
  - 1704
  - 1708
  has: EIP712.recover(DOMAIN_SEPARATOR, v, r, s, data) == authorizer
  says: cancelAuthorization requires the recovery to equal the authorizing holder
  for:
  - evidence-1
  - what
- id: direct-approve
  source: '0xcf63596ca18d7e04f8d4ddc2ec5a9c860b0ad65f'
  file: D3TokenV2.sol
  lines:
  - 739
  - 749
  has: _approve(msg.sender, spender, value);
  says: approve sets the allowance from the caller, no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: direct-transfer
  source: '0xcf63596ca18d7e04f8d4ddc2ec5a9c860b0ad65f'
  file: D3TokenV2.sol
  lines:
  - 803
  - 813
  has: _transfer(msg.sender, to, value);
  says: transfer moves the caller's tokens, no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0xcf63596ca18d7e04f8d4ddc2ec5a9c860b0ad65f'
  has: 1626ba7e
  absent: true
  says: the code holds no final ERC-1271 isValidSignature selector
  for:
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0xcf63596ca18d7e04f8d4ddc2ec5a9c860b0ad65f'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
- id: no-gas-3000
  bytecode: '0xcf63596ca18d7e04f8d4ddc2ec5a9c860b0ad65f'
  has: 610bb8
  absent: true
  says: no fixed 3,000-gas push anywhere in the code
  for:
  - notes
- id: no-gas-6100
  bytecode: '0xcf63596ca18d7e04f8d4ddc2ec5a9c860b0ad65f'
  has: 6117d4
  absent: true
  says: no fixed 6,100-gas push anywhere in the code
  for:
  - notes
- id: ecrecover-builtin
  source: '0xcf63596ca18d7e04f8d4ddc2ec5a9c860b0ad65f'
  file: D3TokenV2.sol
  lines:
  - 1393
  - 1394
  has: address signer = ecrecover(digest, v, r, s);
  says: the recovery is Solidity's builtin ecrecover, which forwards all gas
  for:
  - notes
- id: unpaused
  call: '0xcf63596ca18d7e04f8d4ddc2ec5a9c860b0ad65f'
  fn: paused()(bool)
  is: false
  says: the token is not paused
  for:
  - notes
- id: domain-set
  call: '0xcf63596ca18d7e04f8d4ddc2ec5a9c860b0ad65f'
  fn: DOMAIN_SEPARATOR()(bytes32)
  is: '0x3d51903b93b686aae3d7e99b8e6d9fe7aa719274dd3aa0a40401f45ad81a83f3'
  says: the domain separator is set, so the signed paths are live
  for:
  - notes
- id: no-proxy
  storage: '0xcf63596ca18d7e04f8d4ddc2ec5a9c860b0ad65f'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so this address is not a proxy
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
- who: r-cf63596c, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-139, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: De365 (symbol D3; the study''s name D3TokenV2 is the Solidity contract, the chain names the token
    De365): a Centre-style ERC-20 whose four signed shortcuts (permit, transferWithAuthorization, receiveWithAuthorization,
    cancelAuthorization) each require an EIP-712 recovery equal to the holder named in the call, beside direct approve/transfer;
    whole 100bn supply sits at the owner EOA 0x25eeb75f, who is also the header admin. PQ-19 migration notice, INFORMATIONAL,
    confirmed, no open questions (no project verified, so none named). Refuter agreed (28 checks, incl. domain-separator
    recomputation).'
- who: "reader-139"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Card is clear, complete and factually correct."
  claims: "1584535c7d28dd83aff0be63be0b89c6898d0716976014c0f0d5d0f9c56c7edd"
- who: "skylenet:T-01a28215-a331-7030-8c02-ed68e8112280, GLM"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the four signed shortcuts (permit, transfer, receive and cancel) each recover with the builtin ecrecover to the named holder; the direct approve and transfer are signature-free; the whole 100bn supply sits at an EOA owner"
  claims: "1584535c7d28dd83aff0be63be0b89c6898d0716976014c0f0d5d0f9c56c7edd"
related: []
---

## What happens

De365 (D3) is an ERC20 token whose 100 billion D3 supply sits at its owner's address. A holder can sign permit, a signed transfer or a signed cancellation. A holder whose account takes real code (a delegation still works) loses those signed paths; approve and transfer still work.

## Evidence

- `permit`, `transferWithAuthorization`, `receiveWithAuthorization` and `cancelAuthorization` [recover the signature](https://etherscan.io/address/0xcf63596ca18d7e04f8d4ddc2ec5a9c860b0ad65f#code) and require it to recover to the holder named in the call.
- The [direct transfer and approve](https://etherscan.io/address/0xcf63596ca18d7e04f8d4ddc2ec5a9c860b0ad65f#code) take no signature, so a migrated holder can still move or approve tokens by a direct call.
- The whole 100 billion D3 supply sits at the token's owner [address](https://etherscan.io/address/0x25eeb75fb60c7700fcfd6047bc4467c476753d04), an account with no code.

## Reviewer notes

### Mechanism

De365 (D3) is a Centre-style ERC20: the deployed contract, D3TokenV2, joins a D3TokenV1 core with the EIP-3009 signed transfers and the EIP-2612 permit; initialize minted the initial supply to newOwner and set the roles. The domain separator is set on chain (by initializeV2 or a constructor past the file's end). The four signed functions recover the same way: permit (line 1839) requires EIP712.recover(DOMAIN_SEPARATOR, v, r, s, data) == owner, transferWithAuthorization (line 1629) and receiveWithAuthorization (line 1675) == from, cancelAuthorization (line 1706) == authorizer, each the holder named in the call. EIP712.recover goes through ECRecover.recover to Solidity's builtin ecrecover (line 1393); all gas is forwarded, and the code holds no 3,000- or 6,100-gas push. There is no ERC-1271 branch: both isValidSignature selectors are absent. On a match permit sets the allowance, the transfers move tokens and mark the nonce, cancel marks it. The direct paths, approve (line 747), transfer (line 811), transferFrom, increaseAllowance, decreaseAllowance and burn, take no signature; whenNotPaused and notBlacklisted gate both kinds. At the block the token is unpaused and the whole supply (100 billion D3) sits at the owner 0x25eeb75fb60c7700fcfd6047bc4467c476753d04, an account with no code; no minter function exists, so the supply only shrinks. Under EIP-8151 a holder whose account takes real code stops recovering in all four signed functions; the direct paths keep working.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a holder with code: the final (0x1626ba7e) and legacy (0x20c13b0b) isValidSignature selectors are absent from the runtime code.
- Ruled out: a fixed-gas recovery: the recovery is Solidity's builtin ecrecover in the verified source, and the code holds no PUSH2 0x0bb8 (3,000) or 0x17d4 (6,100).
- Ruled out: a proxy or a delegate: the EIP-1967 implementation and admin slots are empty, and the token's own state (name, domain separator, supply, balances) is read at this address.
- Ruled out: a second signed path that survives migration: every recovery is compared with the holder named in the call, and no function accepts a contract signature.
- Ruled out: other deployments of this code: the study's tables hold one copy, and the dossier read from the node names no proxy, clone or dependent.
- Ruled out: a closed or dormant path: the token is unpaused and the domain separator is set, so the signed paths are live; the study's tables count no transaction calling the token in the 90 days to the block, which the card's activity line states.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
