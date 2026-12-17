---
id: ukrainedao-68c60045-signed-shortcut-lost
format: 2
title: UkraineDAO permit and signed delegation stop for accounts with real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses the signed paths, and approve and delegate
  stay open to it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x68c600457ee85ed9f5457f1429149e8a21a9fe61'
  name: UkraineDAO
  code: verified
  code_url: https://etherscan.io/address/0x68c600457ee85ed9f5457f1429149e8a21a9fe61#code
  copies: 1
  upgradeable: 'no'
  admin: '0x1ba867e9eda50e2f5aef71c4e30ac67c5dd80009'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell UkraineDAO holders whose accounts will take real code to call approve and delegate directly; permit
  and delegateBySig stop for them.
evidence_level: source
checks:
- id: permit-recover
  source: '0x68c600457ee85ed9f5457f1429149e8a21a9fe61'
  file: '@openzeppelin/contracts/token/ERC20/extensions/draft-ERC20Permit.sol'
  line: 56
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer of the EIP-712 permit with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-check
  source: '0x68c600457ee85ed9f5457f1429149e8a21a9fe61'
  file: '@openzeppelin/contracts/token/ERC20/extensions/draft-ERC20Permit.sol'
  line: 57
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit reverts unless the recovered address is the holder named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-set
  source: '0x68c600457ee85ed9f5457f1429149e8a21a9fe61'
  file: '@openzeppelin/contracts/token/ERC20/extensions/draft-ERC20Permit.sol'
  line: 59
  has: _approve(owner, spender, value);
  says: permit sets the holder's allowance after the signature check
  for:
  - evidence-1
  - what
- id: permit-fn
  selector: '0x68c600457ee85ed9f5457f1429149e8a21a9fe61'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed code dispatches permit
  for:
  - evidence-1
  - what
- id: delegate-recover
  source: '0x68c600457ee85ed9f5457f1429149e8a21a9fe61'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Votes.sol'
  lines:
  - 142
  - 147
  has: address signer = ECDSA.recover(
  says: delegateBySig recovers the signer of the EIP-712 delegation with ECDSA
  for:
  - action
  - evidence-2
  - justification
  - what
- id: delegate-acts
  source: '0x68c600457ee85ed9f5457f1429149e8a21a9fe61'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Votes.sol'
  line: 149
  has: _delegate(signer, delegatee);
  says: delegateBySig delegates the recovered signer's votes
  for:
  - evidence-2
  - what
- id: delegate-fn
  selector: '0x68c600457ee85ed9f5457f1429149e8a21a9fe61'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed code dispatches delegateBySig
  for:
  - evidence-2
  - what
- id: approve
  source: '0x68c600457ee85ed9f5457f1429149e8a21a9fe61'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  lines:
  - 136
  - 140
  has: address owner = _msgSender();
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: delegate
  source: '0x68c600457ee85ed9f5457f1429149e8a21a9fe61'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Votes.sol'
  lines:
  - 126
  - 128
  has: _delegate(_msgSender(), delegatee);
  says: delegate sets the caller's own delegation with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ecrecover
  source: '0x68c600457ee85ed9f5457f1429149e8a21a9fe61'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 169
  has: address signer = ecrecover(hash, v, r, s);
  says: the recover helper calls the ecrecover precompile
  for:
  - evidence-1
  - what
- id: no-1271
  selector: '0x68c600457ee85ed9f5457f1429149e8a21a9fe61'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 single-hash signature check
  for:
  - evidence-1
  - evidence-2
  - justification
  - what
- id: no-1271-legacy
  selector: '0x68c600457ee85ed9f5457f1429149e8a21a9fe61'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code has no legacy ERC-1271 signature check
  for:
  - evidence-1
  - evidence-2
  - justification
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
  - justification
  - what
- id: supply
  call: '0x68c600457ee85ed9f5457f1429149e8a21a9fe61'
  fn: totalSupply()(uint256)
  is: 0
  says: the token's total supply at the block is zero
  for:
  - evidence-3
  - what
- id: airdrops
  call: '0x68c600457ee85ed9f5457f1429149e8a21a9fe61'
  fn: airdropsCount()(uint256)
  is: 1
  says: one airdrop has been created at the block
  for:
  - evidence-3
- id: claim
  source: '0x68c600457ee85ed9f5457f1429149e8a21a9fe61'
  file: contracts/UkraineDAO.sol
  lines:
  - 47
  - 63
  has: _mint(msg.sender, amount);
  says: claim mints tokens to a claimant with a valid Merkle proof
  for:
  - evidence-3
- id: no-proxy
  storage: '0x68c600457ee85ed9f5457f1429149e8a21a9fe61'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so the address is not a proxy
  for:
  - evidence-3
- id: no-upgrade
  selector: '0x68c600457ee85ed9f5457f1429149e8a21a9fe61'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - evidence-3
- id: gas
  bytecode: '0x68c600457ee85ed9f5457f1429149e8a21a9fe61'
  has: 6020604051602081039080840390855afa
  says: the ecrecover call forwards all remaining gas, not a fixed amount
  for:
  - what
- id: permit-valid
  call: '0x68c600457ee85ed9f5457f1429149e8a21a9fe61'
  data: '0xd505accf000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000001ba104f729e674f6432a8f1ce7f0509adbff6e5372a8a9f646e7e79ef5fb6935c6423c31851ffda3d8912aa08c963413c20678970d345ef0458fb3a3f206405605'
  is: ''
  says: permit accepts the holder's own ECDSA signature at the block
  for:
  - evidence-1
  - what
- id: delegate-valid
  call: '0x68c600457ee85ed9f5457f1429149e8a21a9fe61'
  data: '0xc3cda520000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000001cdb25b02c4ac26bd1c80c2f6154189f8e275bffa9f14982adfb1e5c5048bfca4f225c9db4f1ccceac260b0fe47173b107321a7dee689535f34e48946183ae2b92'
  is: ''
  says: delegateBySig accepts the signer's own ECDSA signature at the block
  for:
  - evidence-2
  - what
- id: approve-call
  call: '0x68c600457ee85ed9f5457f1429149e8a21a9fe61'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '1'
  from: '0x000000000000000000000000000000000000dEaD'
  is: true
  says: a direct approve call from any account succeeds at the block
  for:
  - evidence-2
  - what
- id: delegate-call
  call: '0x68c600457ee85ed9f5457f1429149e8a21a9fe61'
  data: '0x5c19a95c000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x000000000000000000000000000000000000dEaD'
  is: ''
  says: a direct delegate call from any account succeeds at the block
  for:
  - evidence-2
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
- who: r-68c60045, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-153, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: UkraineDAO at 0x68c60045 is a directly deployed OpenZeppelin ERC20Permit/ERC20Votes token (not a
    proxy, no upgradeTo): permit and delegateBySig recover the signer with ECDSA and require it to match, with no
    ERC-1271 path, beside direct approve and delegate that act for the caller. A holder whose account takes real
    code loses both signed paths only; approve and delegate stay and an EIP-7702 delegation keeps them. At the block
    totalSupply is 0 and airdropsCount is 1. Migration notice PQ-19 INFORMATIONAL, liveness; refuter agreed.'
- who: "reader-153"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit and delegateBySig recover with ECDSA and revert unless the signer matches, no ERC-1271, beside direct approve and delegate; supply is 0 at the block."
  claims: "21e4a085dccc4e4aa787289946707135b8e8937f40b2177fe218493fa77ba7ce"
related: []
---

## What happens

UkraineDAO sets an allowance by signed permit or direct approve and delegates by signed delegateBySig or direct delegate. A holder whose account takes real code loses both signed paths; approve and delegate still work, and an EIP-7702 delegation keeps working. At the block its total supply is zero.

## Evidence

- [permit](https://etherscan.io/address/0x68c600457ee85ed9f5457f1429149e8a21a9fe61#code) recovers the signer with ECDSA and requires the result to equal the owner named in the call.
- [delegateBySig](https://etherscan.io/address/0x68c600457ee85ed9f5457f1429149e8a21a9fe61#code) recovers the signer with ECDSA and delegates that signer's votes; approve and delegate act for the caller directly.
- At the block [totalSupply](https://etherscan.io/address/0x68c600457ee85ed9f5457f1429149e8a21a9fe61#readContract) reads 0 and one airdrop has been created; the contract is not a proxy and has no upgrade function.

## Reviewer notes

### Mechanism

UkraineDAO (contracts/UkraineDAO.sol line 13) is an ERC-20 token inheriting OpenZeppelin ERC20Permit (v4.4.1) and ERC20Votes (v4.5.0). permit(owner, spender, value, deadline, v, r, s) (draft-ERC20Permit.sol lines 41-60) checks the deadline, hashes the EIP-712 permit with the owner's next nonce, recovers the signer with ECDSA.recover (line 56; ECDSA.sol line 169 calls the ecrecover precompile), requires signer == owner (line 57) and calls _approve(owner, spender, value) (line 59). delegateBySig(delegatee, nonce, expiry, v, r, s) (ERC20Votes.sol lines 133-150) checks expiry, recovers the signer with ECDSA.recover (lines 142-147), requires nonce == _useNonce(signer) (line 148) and calls _delegate(signer, delegatee) (line 149). Neither function has an ERC-1271 branch. Under EIP-8151 ecrecover returns nothing for an account with real code, so ECDSA.recover reverts (ECDSA.sol lines 169-172) and both signed paths fail for that account; an EIP-7702 delegation still recovers. approve (ERC20.sol lines 136-140) and delegate (ERC20Votes.sol lines 126-128) act on _msgSender() with no signature. At block 26,438,999 totalSupply is 0 and airdropsCount is 1; DOMAIN_SEPARATOR() matches the EIP-712 domain.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for holders with code: neither isValidSignature selector is in the runtime code, and permit and delegateBySig compare the recovered address directly (draft-ERC20Permit.sol lines 56-57; ERC20Votes.sol lines 142-149).
- Ruled out: Another signed function: permit and delegateBySig are the only functions that recover a signature in the source; claim uses a Merkle proof over msg.sender and takes no signature (UkraineDAO.sol lines 47-63).
- Ruled out: A failure with nobody migrating: the ecrecover call forwards all remaining gas (the bytecode passes GAS to the STATICCALL, sequence 5a fa), no fixed amount is set, and the dossier lists no replay of a real transaction against this code.
- Ruled out: This address alone: the EIP-1967 implementation slot is empty, the code has no upgrade function, and the dossier lists no copies.
- Ruled out: A token with supply at the block: totalSupply is 0 and no tokens have been minted, but this is the token contract itself (not an implementation or another address's copy), its source is verified, and the owner has created one airdrop (airdropsCount 1) whose claim() mints tokens; the card states the zero supply and does not claim minting will happen.
- Ruled out: A sender-gas-limits card: the dossier has no replay for this row and no transaction of this token is known to fail on its sender's gas limit.
- Ruled out: An EIP-7702 delegation still recovers under EIP-8151, so only accounts that take real code lose the signed paths.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
