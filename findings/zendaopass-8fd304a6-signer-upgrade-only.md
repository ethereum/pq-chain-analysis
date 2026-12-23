---
id: zendaopass-8fd304a6-signer-upgrade-only
format: 2
title: ZENPASS staking and whitelist mints stop if its signer key takes real code
status: confirmed
severity: INFORMATIONAL
justification: Users submit one stored key's signatures; no function replaces that key, only a proxy upgrade.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8fd304a6493f6169b147ae6fc929c0fe0ea42279'
  name: ZenDaoPass
  code: verified
  code_url: https://etherscan.io/address/0xb599e866d6c04db3925f95f3e0032941283bdc20#code
  proxy_of: '0xb599e866d6c04db3925f95f3e0032941283bdc20'
  copies: 1
  upgradeable: 'yes'
  admin: '0x0420a9ac16dbdba7b263012db72328ae6ce59d89'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Upgrade the proxy to add a way to replace signerAddress before that key's account moves to real code.
evidence_level: source
checks:
- id: seven
  source: '0xb599e866d6c04db3925f95f3e0032941283bdc20'
  file: contracts/zendao/ZenDaoPass.sol
  lines:
  - 103
  - 106
  has: if (recoverAddr != signerAddress) revert InvalidSignature(recoverAddr);
  says: sevenDaysZazen recovers the signer with ECDSA and reverts unless it equals signerAddress
  for:
  - evidence-1
  - justification
  - what
- id: fourteen
  source: '0xb599e866d6c04db3925f95f3e0032941283bdc20'
  file: contracts/zendao/ZenDaoPass.sol
  lines:
  - 135
  - 138
  has: if (recoverAddr != signerAddress) revert InvalidSignature(recoverAddr);
  says: fourteenDaysZazen makes the same check
  for:
  - what
- id: wl
  source: '0xb599e866d6c04db3925f95f3e0032941283bdc20'
  file: contracts/zendao/ZenDaoPass.sol
  lines:
  - 169
  - 170
  has: if (recoverAddr != signerAddress) revert InvalidSignature(recoverAddr);
  says: wlMint makes the same check
  for:
  - what
- id: human
  source: '0xb599e866d6c04db3925f95f3e0032941283bdc20'
  file: contracts/zendao/ZenDaoPass.sol
  line: 71
  has: if (msg.sender != tx.origin) revert OnlyHuman(msg.sender);
  says: the signed functions require the caller to be the transaction's sender, the user the signature names
  for:
  - what
- id: nosetter
  source: '0xb599e866d6c04db3925f95f3e0032941283bdc20'
  file: contracts/zendao/ZenDaoPass.sol
  lines:
  - 85
  - 95
  has: signerAddress = signer_;
  says: initialize, guarded by initializer, is where signerAddress is written
  for:
  - justification
- id: reinit
  call: '0x8fd304a6493f6169b147ae6fc929c0fe0ea42279'
  fn: initialize(address,address,string,string)()
  args:
  - '0x0000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000001'
  - x
  - x
  reverts_with: 'Initializable: contract is already initialized'
  says: initialize cannot run again on the proxy
  for:
  - justification
- id: signer
  call: '0x8fd304a6493f6169b147ae6fc929c0fe0ea42279'
  fn: signerAddress()(address)
  is: '0x1c2bfa53ae78433a443e6aaf460a066d14b2e730'
  says: the stored signer key is 0x1c2bfa53
  for:
  - evidence-1
  - justification
  - what
- id: signeracct
  code: '0x1c2bfa53ae78433a443e6aaf460a066d14b2e730'
  is: empty
  says: the signer's account has no code at the block
  for:
  - what
- id: exit
  source: '0xb599e866d6c04db3925f95f3e0032941283bdc20'
  file: contracts/zendao/ZenDaoPass.sol
  lines:
  - 199
  - 202
  has: zenverseNft.transferFrom(address(this), msg.sender, z.tokenIds[i]);
  says: exitZazen returns the staked NFTs without a signature
  for:
  - what
- id: force
  source: '0xb599e866d6c04db3925f95f3e0032941283bdc20'
  file: contracts/zendao/ZenDaoPass.sol
  lines:
  - 222
  - 232
  has: zenverseNft.transferFrom(address(this), msg.sender, z.tokenIds[i]);
  says: forceExitZazen returns the staked NFTs without a signature
  for:
  - what
- id: nfts
  call: '0x80a15419a4596f1723c2b416803b9ae7878ed640'
  fn: balanceOf(address)(uint256)
  args:
  - '0x8fd304a6493f6169b147ae6fc929c0fe0ea42279'
  is: 40
  says: the proxy holds 40 Zenverse NFTs
  for:
  - evidence-2
- id: padmin
  call: '0x0420a9ac16dbdba7b263012db72328ae6ce59d89'
  fn: getProxyAdmin(address)(address)
  args:
  - '0x8fd304a6493f6169b147ae6fc929c0fe0ea42279'
  is: '0x0420a9ac16dbdba7b263012db72328ae6ce59d89'
  says: the ProxyAdmin 0x0420a9ac is the proxy's admin
  for:
  - action
  - evidence-2
- id: paowner
  call: '0x0420a9ac16dbdba7b263012db72328ae6ce59d89'
  fn: owner()(address)
  is: '0x29b7b4b6f5f7196683df1f60a073fbadaf7f4af9'
  says: the ProxyAdmin's owner is 0x29b7b4b6
  for:
  - action
  - evidence-2
- id: owneracct
  code: '0x29b7b4b6f5f7196683df1f60a073fbadaf7f4af9'
  is: empty
  says: the ProxyAdmin's owner is an account without code
  for:
  - action
- id: owner
  call: '0x8fd304a6493f6169b147ae6fc929c0fe0ea42279'
  fn: owner()(address)
  is: '0x29b7b4b6f5f7196683df1f60a073fbadaf7f4af9'
  says: the same account owns the contract
  for:
  - action
- id: upgrade
  source: '0x8fd304a6493f6169b147ae6fc929c0fe0ea42279'
  file: '@openzeppelin/contracts/proxy/transparent/ProxyAdmin.sol'
  line: 62
  has: function upgrade(TransparentUpgradeableProxy proxy, address implementation) public virtual onlyOwner {
  says: the ProxyAdmin's owner can upgrade the proxy
  for:
  - action
  - evidence-2
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-8fd304a6, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1: staking is not only signed; exitZazen(id, true) restarts a finished stake with no signature;
    say new stakes and whitelist mints need the signature (the card was edited after this answer)'
- who: reader-206, the reader who settled the row (also its author)
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ZENPASS proxy; PQ-17, INFORMATIONAL, unfixed: third-party. Users submit signatures of one stored
    key, and only a proxy upgrade replaces it. Reader''s corrections: the author''s question on last use is answered
    from an index of traces (March 2023), and after the refuter the card says that starting a new stake, not any
    stake, needs the signature.'
- who: "reader-206"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the three signed functions compare ECDSA with signerAddress, written only by the locked initializer; exits and a restart take no signature; the ProxyAdmin's owner can upgrade."
  claims: "3bb8f4f6f12874a393cb99466b6b9d162264e72a1bca45242dfc2bef6d394369"
related: []
---

## What happens

ZENPASS lets a user start a new stake or mint a whitelist pass only with an ECDSA signature from its stored signer key. If that key's account takes real code, these calls fail; an EIP-7702 delegation keeps working. The user sends the call and cannot make the signer vouch. Exits need no signature.

## Evidence

- [sevenDaysZazen](https://sourcify.dev/#/lookup/0xb599e866d6c04db3925f95f3e0032941283bdc20) recovers the signer of the caller's request and reverts unless it equals signerAddress.
- The [proxy](https://etherscan.io/address/0x8fd304a6493f6169b147ae6fc929c0fe0ea42279#code) holds 40 Zenverse NFTs and its owner can upgrade it through a ProxyAdmin.

## Reviewer notes

### Mechanism

sevenDaysZazen, fourteenDaysZazen and wlMint (ZenDaoPass.sol lines 97-177) hash the caller with the request, recover the signer with ECDSA and revert unless it equals signerAddress, which only initialize writes (line 91); initialize already ran. The owner functions are setBaseURI and setZenverseNft; none writes signerAddress. The proxy's ProxyAdmin 0x0420a9ac is owned by 0x29b7b4b6, an account without code that also owns the contract, and can upgrade the implementation. Guards at the block: zazenCounter 107 of 900, wlCounter 1 of 100, no pause; the signed paths are open. exitZazen and forceExitZazen need no signature and return the staked NFTs. Every signed function requires msg.sender == tx.origin, so the user sends the transaction and the signer's account is not called in it. An index of traces shows no stake or mint after block 16,768,665 (March 2023); only an approval followed.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or second path for a signer with code: the three signed functions only compare the ECDSA result with signerAddress (lines 106, 138, 170).
- Ruled out: a setter for the key: the owner functions are setBaseURI and setZenverseNft (lines 235-241); initialize reverts as already initialized.
- Ruled out: an unset or code-holding key: signerAddress is 0x1c2bfa53, which holds no code at the block.
- Ruled out: locked NFTs: exitZazen and forceExitZazen return the stored token ids to the staker without a signature (lines 179-233).

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
