---
id: estoken-e3b63edb-signed-shortcut-lost
format: 2
title: xMORI holders whose accounts take real code lose permit and signed delegation
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks until a holder's account takes real code, and the holder can still approve and delegate
  by direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe3b63edb27981c3d59003b9b21a182c6c80b35b9'
  name: EsToken
  code: verified
  code_url: https://etherscan.io/address/0xe7b20c648ead7cb2f1cd05da8cdafb7b30149b41#code
  proxy_of: '0xe7b20c648ead7cb2f1cd05da8cdafb7b30149b41'
  copies: 2
  family: b6dce6ff42a385031d45f27c052019c7
  upgradeable: 'yes'
  admin: '0xe93a518ac055db28a44240500ee94ca5e47599bc'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit and delegateBySig stop once an account takes real code; approve, delegate and an
  EIP-7702 delegation keep working.
evidence_level: source
checks:
- id: supply
  call: '0xe3b63edb27981c3d59003b9b21a182c6c80b35b9'
  fn: totalSupply()(uint256)
  is: 3969894276373052245237
  says: the token's outstanding supply, about 3,970 xMORI
  for:
  - evidence-2
  - what
- id: transfer-reverts
  source: '0xe7b20c648ead7cb2f1cd05da8cdafb7b30149b41'
  file: contracts/tokens/EsToken.sol
  lines:
  - 32
  - 34
  has: revert("not authorized")
  says: every transfer reverts, so tokens only move by mint and burn
  for:
  - what
- id: votes
  source: '0xe7b20c648ead7cb2f1cd05da8cdafb7b30149b41'
  file: contracts/tokens/EsToken.sol
  line: 14
  has: contract EsToken is OwnableUpgradeable, ERC20VotesUpgradeable
  says: 'the token is an ERC20Votes token: holders delegate voting power'
  for:
  - what
- id: permit
  source: '0xe7b20c648ead7cb2f1cd05da8cdafb7b30149b41'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  lines:
  - 71
  - 72
  has: 'require(signer == owner, "ERC20Permit: invalid signature")'
  says: permit recovers the signature with ECDSA and requires it to recover the holder
  for:
  - action
  - evidence-1
  - justification
  - what
- id: delegsig
  source: '0xe7b20c648ead7cb2f1cd05da8cdafb7b30149b41'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20VotesUpgradeable.sol'
  lines:
  - 182
  - 189
  has: _delegate(signer, delegatee);
  says: delegateBySig recovers the signer with ECDSA and delegates the signer's votes
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0xe7b20c648ead7cb2f1cd05da8cdafb7b30149b41'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  line: 139
  has: ecrecover(hash, v, r, s)
  says: the recovery is the precompile call that EIP-8151 empties for accounts with real code
  for:
  - action
  - evidence-1
  - justification
  - what
- id: throw
  source: '0xe7b20c648ead7cb2f1cd05da8cdafb7b30149b41'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  lines:
  - 151
  - 154
  has: _throwError(error)
  says: a failed recovery reverts the call, so permit and delegateBySig fail cleanly
  for:
  - notes
- id: approve
  source: '0xe7b20c648ead7cb2f1cd05da8cdafb7b30149b41'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 141
  - 144
  has: address owner = _msgSender();
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: delegate
  source: '0xe7b20c648ead7cb2f1cd05da8cdafb7b30149b41'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20VotesUpgradeable.sol'
  lines:
  - 166
  - 168
  has: _delegate(_msgSender(), delegatee);
  says: delegate gives the caller's own votes to a delegatee without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0xe7b20c648ead7cb2f1cd05da8cdafb7b30149b41'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0xe7b20c648ead7cb2f1cd05da8cdafb7b30149b41'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-fn
  selector: '0xe7b20c648ead7cb2f1cd05da8cdafb7b30149b41'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed code has the permit function
  for:
  - notes
- id: delegsig-fn
  selector: '0xe7b20c648ead7cb2f1cd05da8cdafb7b30149b41'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed code has the delegateBySig function
  for:
  - notes
- id: mintgate
  source: '0xe7b20c648ead7cb2f1cd05da8cdafb7b30149b41'
  file: contracts/tokens/EsToken.sol
  line: 55
  has: require(msg.sender == vester || esTokenMinter[msg.sender] == true, "not authorized");
  says: mint and burn need the vester or an approved minter
  for:
  - notes
- id: mintpath
  source: '0xe7b20c648ead7cb2f1cd05da8cdafb7b30149b41'
  file: contracts/tokens/EsToken.sol
  lines:
  - 64
  - 68
  has: IDividends(dividends).allocate(user, reward)
  says: a mint also registers the grant in the dividends contract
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
- who: r-0xe3b63edb, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-123, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: xMORI, the EsToken behind a transparent proxy: holders set allowances and delegate votes by signed
    permit and delegateBySig or by direct approve and delegate, and both signed paths recover the holder with the
    precompile ecrecover (reverting on failure) with no ERC-1271 selector in the deployed code, so a holder whose
    account takes real code loses only the two signed paths; an EIP-7702 delegation still recovers. PQ-19 (signed-shortcut-lost)
    re-rated LOW to INFORMATIONAL as a migration notice. The token is live with about 3,970 xMORI outstanding at
    the block. Which addresses hold the supply and whether the signed paths were ever used stay open outside the
    card (log reads only), and no team is named in verified source, so the action goes to holders through the operator.
    Author and refuter agree; no correction was needed.'
- who: "reader-123"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-ran ok: permit and delegateBySig recover via the ecrecover precompile with no ERC-1271 path, and approve and delegate do the same acts directly, so PQ-19 fits."
  claims: "6e6c3269f1e385d70709b94db5a8c0732b95b25dca2ed0b299661185a03f7a75"
related: []
---

## What happens

xMORI is a non-transferable voting token with about 3,970 xMORI outstanding. A holder can set an allowance or delegate votes by a signed permit or delegation, or directly. A holder whose account takes real code loses the signed paths; the direct calls and an EIP-7702 delegation keep working.

## Evidence

- The [verified source](https://etherscan.io/address/0xe7b20c648ead7cb2f1cd05da8cdafb7b30149b41#code) recovers each permit and signed-delegation signature with ECDSA; it never asks the holder's account.
- [approve and delegate](https://etherscan.io/address/0xe7b20c648ead7cb2f1cd05da8cdafb7b30149b41#code) do the same acts without a signature; about 3,970 xMORI are outstanding.

## Reviewer notes

### Mechanism

EsToken is an OpenZeppelin ERC20VotesUpgradeable with ERC20PermitUpgradeable behind a transparent upgradeable proxy; this card reads state through the proxy and code from the implementation its EIP-1967 slot names. permit hashes the EIP-712 permit struct with the domain of the token name and version 1, recovers the signer with ECDSAUpgradeable.recover (the ecrecover precompile) and requires the recovered address to equal the owner argument, consuming that owner's permit nonce. delegateBySig recovers the same way and delegates the recovered signer's votes, consuming the signer's nonce. Both revert when the precompile returns nothing, and neither asks the holder's account: the final and legacy ERC-1271 selectors are absent from the code, and the recovered address is only compared with the owner argument or used as the delegator. approve and delegate do the same two acts from the caller without a signature. EsToken reverts every transfer, so tokens only enter and leave an address through mint and burn by the vester or an approved minter; minting also registers the grant in the dividends contract. About 3,970 xMORI were outstanding at the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: the final and legacy isValidSignature selectors are absent from the implementation's code, and permit and delegateBySig never call the holder.
- Ruled out: a fixed gas amount on the recovery: both recoveries call ecrecover from Solidity with no gas argument, so nothing fails with nobody migrating; no replay of a failing transaction is recorded for this address.
- Ruled out: a signature another party holds and checks later (a rated finding): each signature is consumed in the same call that acts on it.
- Ruled out: disuse: about 3,970 xMORI are outstanding and transfers revert, so the supply sits with the addresses it was minted to; the signed paths are live functions of the deployed code.
- Ruled out: other copies: the row counts 2 addresses running this code; this card describes this proxy alone, whose state was read through the proxy at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
