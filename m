Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.218
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797676035;
	b=yra07bFghvro5g46yL1sR9Q9aQeNh41Q1uzwByTOVvcu6PWfR7ZXJCWp7Fe9Pin5yJ4x
	 uSdD51tgV7JPx+JKI/LPpG/SqGajrmPJS6xIVOm0XpfwvBDW47rfXRkUrsRjevSFNC1Tn
	 l4PT4xzEnRe/DygKpV+Tq/I85YSyf4StZa6yUf0HMDVEiYjzJmBXDlNtW00uFMGz12P9G
	 /P3iwFW+gG7wLLQxhZ2IYcQ5IJBXButPU6bWJyUrNsoN9AbtnQ91rzQqeeSUKIdy+k6S+
	 oWRydn3g4pYo7444Ai1fw0Zmx7Bgpk9QeExxFO34UT0wIUJXt5KZLIQ7FwoS2LHCrqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797676035;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:CC:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=m1F3wZr2pNq4AIcUBZkd1kXgTNu2Nuv1RKI7SEjGjmk=;
	b=NX8czHwettueBCKX2nYrte4FpGf8uKxPbsAc4+DMThdu6ZnNCV/6HdavXxotmeqtIbQE
	 6NHdHsp+DnSAGus9n8/9Sme9aI9V+FVMhj1a791ICCiv7d9FhdlWez/K/hriYlPUd47k9
	 eVvMVOj1MyLsJf+JEStfx/lPpJouL+muWavmSiUxy6OryLJpNAleyJCSaUSWGIhaYAKq7
	 NxlXibOAw56iOil/knJKdsR9AI4bQwyee/uwylCxTqJBZbJaYydMC676R0VM8oghTzpYs
	 YS4ZwEvdHd4HYkm96jrICXPV6Z4Kjs47BgnuAW1AEoMueJCXDsCDFMsMC+8gE1yNQ7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=exz+ra9F;
	arc=none smtp.remote-ip=113.46.200.218
Received: from canpmsgout03.his.huawei.com (canpmsgout03.his.huawei.com [113.46.200.218])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46615606A32F
	for <sashiko-reviews@lists.linux.dev>; Sat, 19 Dec 2026 10:27:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46615606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=exz+ra9F
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=m1F3wZr2pNq4AIcUBZkd1kXgTNu2Nuv1RKI7SEjGjmk=;
	b=exz+ra9FcfzacaA4ojGI1fwXfL0Pc4hl3OxIJ/KTqQ402cryvzgjVW+BEvMmNks9hx86foew6
	FLKFR6f+AwlBvODfzbeJLF9Mrfr93rQ5Aod0lago/MHTe7iZ+REUZBGp/CH7eiNunuj6/15Jx1b
	TDkj9kOfWMgZoMS1FxYEEzI=
Received: from mail.maildlp.com (unknown [172.19.163.0])
	by canpmsgout03.his.huawei.com (SkyGuard) with ESMTPS id 4js0yj6zQQzpSwC;
	Sat, 19 Dec 2026 18:25:17 +0800 (CST)
Received: from kwepemo200009.china.huawei.com (unknown [7.202.195.26])
	by mail.maildlp.com (Postfix) with ESMTPS id 2AA6A40561;
	Sat, 19 Dec 2026 18:27:03 +0800 (CST)
Received: from [10.174.185.4] (10.174.185.4) by kwepemo200009.china.huawei.com
 (7.202.195.26) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Sat, 19 Dec
 2026 18:27:02 +0800
Message-ID: <8dce46b5-82a8-4d16-a75c-8be8452ecbac@huawei.com>
Date: Sat, 19 Dec 2026 18:27:01 +0800
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 1/2] mm/memfd: reject seal additions while the mapping
 is frozen
To: <sashiko-reviews@lists.linux.dev>, Hugh Dickins <hughd@google.com>, David
 Hildenbrand <david@kernel.org>, Pasha Tatashin <pasha.tatashin@soleen.com>,
	Mike Rapoport <rppt@kernel.org>, Pratyush Yadav <pratyush@kernel.org>
CC: Baolin Wang <baolin.wang@linux.alibaba.com>, Andrew Morton
	<akpm@linux-foundation.org>, Shuah Khan <shuah@kernel.org>,
	<linux-mm@kvack.org>, <kexec@lists.infradead.org>, <hewenliang4@huawei.com>
References: <20261217113820.220143-1-longwei27@huawei.com>
 <20261217113820.220143-2-longwei27@huawei.com>
 <sashiko-outbox-277477@kernel.org>
From: Long Wei <longwei27@huawei.com>
In-Reply-To: <sashiko-outbox-277477@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: kwepems500002.china.huawei.com (7.221.188.17) To
 kwepemo200009.china.huawei.com (7.202.195.26)

Thanks for the review. Agreed on both points:

- F_SEAL_SEAL is permanent, so its -EPERM must take precedence over the
  temporary -EBUSY from the frozen state.
- Re-adding an existing seal is a no-op and should not be rejected while
  frozen.

I'll send v4 shortly with:

- Frozen check moved below the F_SEAL_SEAL check.
- -EBUSY only when new seal bits are actually added:
  (seals & ~(*file_seals)) is non-zero.
- Selftest extended to cover the no-op and F_SEAL_SEAL precedence.

Updated check:

```c
if (*file_seals & F_SEAL_SEAL) {
	error =3D -EPERM;
	goto unlock;
}

if ((seals & ~(*file_seals)) && memfd_file_is_frozen(file)) {
	error =3D -EBUSY;
	goto unlock;
}

Thanks,
Long Wei

=E5=9C=A8 2026/12/18 19:41, sashiko-bot@kernel.org =E5=86=99=E9=81=93:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] mm/memfd: frozen check in memfd_add_seals() overrides
>   F_SEAL_SEAL EPERM
> --
>=20
> commit 7e80d939233b6914985187b973f6373b90c78921
> Author: Long Wei <longwei27@huawei.com>
>=20
> mm/memfd: reject seal additions while the mapping is frozen
>=20
> This commit adds shmem_is_mapping_frozen() and makes memfd_add_seals()
> return -EBUSY when the shmem mapping is frozen, preventing seal additio=
ns
> between preserve() and unpreserve() or between retrieve() and finish().=

>=20
>> diff --git a/mm/memfd.c b/mm/memfd.c
>> index f9a01bacb2fd1..69e2cfd4ed697 100644
>> --- a/mm/memfd.c
>> +++ b/mm/memfd.c
>=20
> [ ... ]
>=20
>> @@ -292,6 +300,11 @@ int memfd_add_seals(struct file *file, unsigned i=
nt seals)
>> =20
>>  	inode_lock(inode);
>> =20
>> +	if (memfd_file_is_frozen(file)) {
>> +		error =3D -EBUSY;
>> +		goto unlock;
>> +	}
>> +
>>  	file_seals =3D memfd_file_seals_ptr(file);
>>  	if (!file_seals) {
>>  		error =3D -EINVAL;
>=20
> [Severity: Medium]
> Should memfd_file_is_frozen(file) be checked after (*file_seals &
> F_SEAL_SEAL) so permanent -EPERM errors are not overridden by -EBUSY?
>=20
> __shmem_get_inode() initializes info->seals to F_SEAL_SEAL, so a defaul=
t
> memfd created without MFD_ALLOW_SEALING permanently rejects new seals.
> Returning -EBUSY while it is frozen signals a temporary error even thou=
gh
> retrying after unfreeze will still fail with -EPERM.
>=20
> Checking before reading *file_seals also rejects idempotent calls that =
add
> no new seal bits, such as re-adding an already-present seal, with -EBUS=
Y
> instead of succeeding.
>=20
> Existing frozen checks such as shmem_setattr() evaluate permanent seal
> restrictions before SHMEM_F_MAPPING_FROZEN and skip the check on no-ops=
=2E
> Moving the frozen check after (*file_seals & F_SEAL_SEAL) and gating it=
 on
> new seal bits being added would preserve -EPERM precedence and no-op ca=
lls.
>=20

