Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.17.22
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796195857;
	b=PxYpDzGX7MgDo7nMUe7skQSps68hAScLBeOIT2qSi5kYBcihqJYzUBlmZVksksXUUOib
	 qm8ClE0+DJln98TF3bIlEwEOc7UYKg+ssKib0gcC4bS5Vm8XNczcQQpmudFzdCUbVhKtd
	 pbWJp0Nof5kmPqazge0qEe3D5C/n+lzh3H3gXILkonQ1kF14Ig10tttP/Yi0m+3VmmxxK
	 tJnsKo4DzYKcczTSkMpNCNhy+dM/ll0F96Y2KIf0hN3UPR8rNGyz2g8tPP06NsNp9OVB5
	 SuGI5mReGofsOjSXdlUfUFWcrgS/AMhtGbWkL/+FVCGsqxRdVn65cOMVgtjVBKZXR1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796195857;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=lNXzBHeHz0YCRWaJMeDmBaqQLDOFN4/sDK6zrB7oYpE=;
	b=M1LvHzVPfd+Tcq8hvWJd3sonpXwmLt7MrxGCIb1TjT3tsMwclJSZaCSFjJtHADEExJrI
	 D6DZd/+62vqAeg5E7gwI2Dr40ZdQ0UkWcJh7y+jCFyHxU7rTIPlAGUJFEfu5xvA9xQBar
	 k4ipQ8WVEOKU346N2dzzrLXZozVsTZGOUFzP6HLITonvFC7WRmrDu8eLXrWeKdi19M4hy
	 Xbd069G7Gv1SOMLHYBrWToA4yw3UyxFXM/6FyDLXN9Jf0VVUsFsyLaeym601ac3UHq7uv
	 8L7bBeRNZ1yIcCQ+QYctBcCxasnvxM6JlFHLr6tsu1ZJmjX2GWpUaBRsElsBPpJBhLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.com;
	spf=pass smtp.mailfrom=gmx.com;
	dkim=pass header.d=gmx.com header.i=quwenruo.btrfs@gmx.com header.a=rsa-sha256 header.s=s31663417 header.b=coL0Dtz7;
	arc=none smtp.remote-ip=212.227.17.22
Received: from mout.gmx.net (mout.gmx.net [212.227.17.22])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91504606A31A
	for <sashiko-reviews@lists.linux.dev>; Wed,  2 Dec 2026 07:17:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91504606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.com header.i=quwenruo.btrfs@gmx.com header.a=rsa-sha256 header.s=s31663417 header.b=coL0Dtz7
DKIM2-Signature:  i=1; m=1; t=1796195854;
 mf=PHF1d2VucnVvLmJ0cmZzQGdteC5jb20+;
 rt=PHNhc2hpa28tcmV2aWV3c0BsaXN0cy5saW51eC5kZXY+;
 d=gmx.com;
 s=s31663417:rsa-sha256:jqoZ57Ze00b/K18Qz6dKEicLYdTU
   81GBIZTt2SEyW2p2j5skY+/mS3kkbJ71i0z5HMjWh6Kg02j8DP9j5wNbo4ibl6hcE4FMy5tflrc
   FLlE4asspNJ/1Vu8MhATgQNA6BegSakFJtiWCwqmO+1Hgg2Q8ldEyCyGzAkBpB/e+WBGY7qmCPs
   OrcgslkLBFe3Z5MpoK6w6iiMx2xsJJZEsKSNcM6xgCCmI9KoBeiBguFdM8yJx49P/3ntfRLdVeK
   kRX58w/lvQBnSYcKh20OYgjTZepCI3J8OupWYqVTUFkzNB1kCy87c6j6E1gGBF99J/NvW3SfJV/
   aDm6DL/zyE8clw==;
Message-Instance:  m=1;
 h=sha256:
   4tZcVZEgMBwP5yozCFxQxU1Op2ubJvwzKMdtW4okt44=:
   vlAWkC8WwBWhSG2ANcrELqE6libMUw2oIbp/lkZrp8k=,
  sha512:
   SvpP2ED/fGbFNM+uMrunCmfqzZALniqkgbSACMobOtPMFFJoLaNv+qKfJA0/vy5a8Uvusd+BvY5Pbo6J5jVTPQ==:
   jZEsDTdlKR7bL54Zg0vWqXmX9VzgcO6CAET54InfT7LOkAem6losA9Xte1nRryQksUl4r2C1pY6DA/WFoET4Ig==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.com;
	s=s31663417; t=1796195848; x=1796800648; i=quwenruo.btrfs@gmx.com;
	bh=lNXzBHeHz0YCRWaJMeDmBaqQLDOFN4/sDK6zrB7oYpE=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=coL0Dtz77/eU5D4ychpD/er5AOt7dnZuZuAAUle4dwWux6YI1T50NLjzpjISTcpU
	 CrfCH+iIyY+0fgWYL+1GAAVrKwd89i6inrO2FgmYIyzYilWA0wu+kaHJIRxhO7+3Z
	 y0NTBQLsmSuIq24whU71bXxKZA430m+XTl5C+Aj5zXp/aezuIfwDSyPBHGEy8Uz22
	 DuzOeJaGY5EViGp2mtMsmRcmBWmqpTX9qQ8zI/WWzqnLV/x9Wixgcf8xKMZgzR8bt
	 1RoDdqoyR+naCWhikWE+K+YQEpFVvQYmwIkP/kCDy6jYkIovO/8tvDiPuWppQ0Nqi
	 UPemaeSGDHEe+JIxiw==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx104
 [212.227.17.174]) with ESMTPSA (Nemesis) id 1MOA3F-1xs8UR49gf-00KBou; Wed, 02
 Dec 2026 08:17:27 +0100
Message-ID: <764fc214-1f91-4078-ba38-0eaa246f8eb4@gmx.com>
Date: Wed, 2 Dec 2026 17:47:17 +1030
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
Subject: Re: [PATCH v2] btrfs: re-attach folio private when a released folio
 gets dirtied
To: sashiko-reviews@lists.linux.dev, Brahmajit Das <listout@listout.xyz>,
 dsterba@suse.com
Cc: clm@fb.com, mason@kernel.org, david@kernel.org, jgg@ziepe.ca,
 jhubbard@nvidia.com, peterx@redhat.com, linux-mm@kvack.org,
 syzkaller-bugs@googlegroups.com,
 syzbot+d6f123d4060990f0f3ff@syzkaller.appspotmail.com, dsterba@suse.cz
References: <20261202040816.4163572-1-listout@listout.xyz>
 <sashiko-outbox-244930@kernel.org>
Content-Language: en-US
From: Qu Wenruo <quwenruo.btrfs@gmx.com>
Autocrypt: addr=quwenruo.btrfs@gmx.com; keydata=
 xsBNBFnVga8BCACyhFP3ExcTIuB73jDIBA/vSoYcTyysFQzPvez64TUSCv1SgXEByR7fju3o
 8RfaWuHCnkkea5luuTZMqfgTXrun2dqNVYDNOV6RIVrc4YuG20yhC1epnV55fJCThqij0MRL
 1NxPKXIlEdHvN0Kov3CtWA+R1iNN0RCeVun7rmOrrjBK573aWC5sgP7YsBOLK79H3tmUtz6b
 9Imuj0ZyEsa76Xg9PX9Hn2myKj1hfWGS+5og9Va4hrwQC8ipjXik6NKR5GDV+hOZkktU81G5
 gkQtGB9jOAYRs86QG/b7PtIlbd3+pppT0gaS+wvwMs8cuNG+Pu6KO1oC4jgdseFLu7NpABEB
 AAHNIlF1IFdlbnJ1byA8cXV3ZW5ydW8uYnRyZnNAZ214LmNvbT7CwJQEEwEIAD4CGwMFCwkI
 BwIGFQgJCgsCBBYCAwECHgECF4AWIQQt33LlpaVbqJ2qQuHCPZHzoSX+qAUCat7o8gUJFKS8
 OQAKCRDCPZHzoSX+qAogB/9C5ErH7KGAGpcLPte3Wcfdt3acCkGAuMpCjqOt8BVw30mX0kmF
 SRo2nODjz8YsYhWR1T8L3ylANAS/IGIJ64idBmObaqGHQn845nXLIvG33LqMsAGXmOJdRgTT
 BnBA+QFCEIZpo7L9Qt1dOQdHSpHT31Ta1kKsbDm582KPVBl6KRcJJBnjudIerOA1/L/zEyDa
 YjIfHIcvuM3Xm8AS00iBpsmc151QgCPljqnSRXBiup9C1oMgVlaROhY1iDam4UIQB6glkHQs
 LZhUmFDNimX5LxfOzi2pFJSjJvPclRZVX7Sq6XhK/OFb6IvswN7i0nUYZMQfuGDNqGn70ic3
 AQImzsBNBFnVga8BCACqU+th4Esy/c8BnvliFAjAfpzhI1wH76FD1MJPmAhA3DnX5JDORcga
 CbPEwhLj1xlwTgpeT+QfDmGJ5B5BlrrQFZVE1fChEjiJvyiSAO4yQPkrPVYTI7Xj34FnscPj
 /IrRUUka68MlHxPtFnAHr25VIuOS41lmYKYNwPNLRz9Ik6DmeTG3WJO2BQRNvXA0pXrJH1fN
 GSsRb+pKEKHKtL1803x71zQxCwLh+zLP1iXHVM5j8gX9zqupigQR/Cel2XPS44zWcDW8r7B0
 q1eW4Jrv0x19p4P923voqn+joIAostyNTUjCeSrUdKth9jcdlam9X2DziA/DHDFfS5eq4fEv
 ABEBAAHCwHwEGAEIACYCGwwWIQQt33LlpaVbqJ2qQuHCPZHzoSX+qAUCat7pCgUJFMw7KQAK
 CRDCPZHzoSX+qEjbB/9crFFjips2NKxkt2XUutUIKjBoUlg/xCeFIj8PsTuJePhrV9HzgKsa
 rJgSqo3t78oQWmeaP9WPoDYjfhOkQXEs+G9UwHe/LENm70+Q1jrwY3nlcR3YrkDCJ+EvMZOW
 ackgcOYn46Iri9DN91FbSTszPMnwHi/nf0aeJXicO9krrY5C8mUxv4CSKeKSRg/5BR59uDiy
 9CMRHDtIDnpDWaLOXtUeowCdiC5O/jA571PMFx3Aolc7g4SSyNbYodblCBOdJrh0CVm2LlQW
 3SXrvFpSAw7LMVDgsS8pTRt4A11eTIS7mz0zqafTohXP1wt+575IBHK5ZpThQb+PzSQmxAqa
In-Reply-To: <sashiko-outbox-244930@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:HOJZgzMlttfhSbqiwmGvELG+A+7d1n/dRN04ZUVMnw7H1pKF6ln
 cbIOxHDncYPLFC/3BdjzX47wDcZgfDz6o1+mPYzJhovhDqa1ePH+X/uyfhG58jAqtwvKgI6
 AQwtDvX8rnlj7amvQ7dmX8krmFeQBJ0tfz/+VeK88oMXY9LoAAD2fb/GA6Tqb9UxOG3Xcc+
 B3tb9U/r7AjZwAkfhaEeQ==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:TTzE4PL9CCA=;G94RugAXpW46b60twzp/R1N8MAa
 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



=E5=9C=A8 2026/12/2 16:21, sashiko-bot@kernel.org =E5=86=99=E9=81=93:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [High] btrfs: missing Signed-off-by trailer in commit message
> - [High] btrfs: NULL deref in btrfs_folio_end_lock_bitmap() after
>    GFP_NOWAIT failure
> --
>=20
> commit 95b6c92f6e43e75b16963da0d7b8d1fc848e76eb
> Author: Brahmajit Das <listout@listout.xyz>
>=20
>> btrfs: re-attach folio private when a released folio gets dirtied
>>
>> syzbot reported an assertion failure in wait_subpage_spinlock():
>>
>>    assertion failed: folio_test_private(folio) && folio_get_private(fol=
io),
>>    in fs/btrfs/inode.c:7616
>>    kernel BUG at fs/btrfs/inode.c:7616!
>>    Call Trace:
>>     btrfs_invalidate_folio+0x26e/0xc50
>>     extent_writepage fs/btrfs/extent_io.c:2058 [inline]
>>     extent_write_cache_pages fs/btrfs/extent_io.c:2843 [inline]
>>     btrfs_writepages+0x129f/0x28c0
>>     do_writepages+0x338/0x560
>>     filemap_fdatawrite_range+0x1ef/0x2f0
>>     btrfs_start_ordered_extent_nowriteback+0x305/0x6e0
>>     btrfs_page_mkwrite+0x856/0x1a40
>>     ...
>>     __gup_longterm_locked+0x1032/0x15c0
>>     ...
>>     blkdev_direct_IO+0x121d/0x17b0
>>     aio_read+0x33a/0x4d0
>>
>> The program does an O_DIRECT read into a MAP_SHARED mapping of a btrfs
>> file, while the same file is being truncated.
>>
>> A dirty folio of a btrfs data inode is expected to have folio::private,
>> but a folio can lose it while it stays in the page cache and is pinned
>> by an in-flight O_DIRECT read, e.g.:
>>
>>    truncate_inode_partial_folio()
>>      folio_invalidate(folio, offset, length)
>>        btrfs_invalidate_folio()
>>          btrfs_release_folio()          /* folio is clean */
>>            __btrfs_release_folio()
>>              clear_folio_extent_mapped()
>>      folio_split_or_unmap()
>>        folio_split()                    /* fails, the folio is pinned *=
/
>>
>> or from any failed large folio split, as __folio_freeze_split_file()
>> calls filemap_release_folio() before folio_ref_freeze().
>>
>> When the read completes, the folio is re-dirtied without notifying the
>> fs:
>>
>>    bio_release_pages()
>>      folio_mark_dirty()
>>        btrfs_data_dirty_folio()
>>          filemap_dirty_folio()
>>
>> If the folio is beyond EOF by then, btrfs_data_dirty_folio() does not
>> touch any btrfs state, and the next writeback calls folio_invalidate()
>> on a folio without private, triggering the above ASSERT() in the
>> bs < folio size case.  If the folio straddles EOF,
>> btrfs_folio_set_fixup_dirty() dereferences the NULL folio private
>> instead.
>>
>> Fix it by re-attaching the folio private in btrfs_data_dirty_folio()
>> if it is missing.  ->dirty_folio() may not block, so use GFP_NOWAIT.
>> The new folio state has empty bitmaps while the folio, which was only
>> released and not invalidated, may still be uptodate, so sync the
>> uptodate bitmap with the folio flag.
>>
>> If the allocation fails, skip marking the blocks for fixup rather than
>> dereferencing a NULL private, and attach the private in the beyond-EOF
>> branch of extent_writepage(), which can sleep, before calling
>> folio_invalidate().
>>
>> Note: syzbot has no reproducer for this issue.  The fix was only build
>> tested, the race has not been reproduced locally.
>>
>> This patch was written with the help of an AI coding assistant (Claude)=
,
>> from the syzbot report, console log and review feedback.
>>
>> Reported-by: syzbot+d6f123d4060990f0f3ff@syzkaller.appspotmail.com
>> Closes: https://syzkaller.appspot.com/bug?extid=3Dd6f123d4060990f0f3ff
>> Fixes: 0680cbbf39ca ("btrfs: trigger cow fixup via dirty_folio()")
>=20
> [Severity: High]
> The commit message is missing a Signed-off-by: trailer.
>=20
>> diff --git a/fs/btrfs/inode.c b/fs/btrfs/inode.c
>> index 95c9530554d02..f30f334a099e9 100644
>> --- a/fs/btrfs/inode.c
>> +++ b/fs/btrfs/inode.c
>> @@ -10739,7 +10739,27 @@ static bool btrfs_data_dirty_folio(struct addr=
ess_space *mapping,
>>   				    round_up(i_size_read(&inode->vfs_inode),
>>   					     fs_info->sectorsize));
>>  =20
>> -	if (range_end > page_start)
>> +	/*
>> +	 * The folio may have lost its private while it stayed in the page
>> +	 * cache, e.g. btrfs_release_folio() from a partial invalidation or
>> +	 * from a failed large folio split, while it was pinned by GUP.  When
>> +	 * the pin is released, the folio is dirtied through here, so
>> +	 * re-attach the private, as every dirty folio is expected to have it=
.
>> +	 *
>> +	 * We may not block here, thus GFP_NOWAIT.  If that fails, writeback
>> +	 * attaches it later for folios beyond EOF.
>> +	 *
>> +	 * The new folio state has empty bitmaps.  The folio has not been
>> +	 * invalidated, only released, thus can still be uptodate, so sync
>> +	 * the uptodate bitmap with the folio flag.
>> +	 */
>> +	if (unlikely(!folio_test_private(folio)) &&
>> +	    set_folio_extent_mapped_gfp(folio, GFP_NOWAIT | __GFP_NOWARN) =3D=
=3D 0 &&
>> +	    folio_test_uptodate(folio))
>> +		btrfs_folio_set_uptodate(fs_info, folio, page_start,
>> +					 folio_size(folio));
>> +
>> +	if (range_end > page_start && folio_test_private(folio))
>>   		btrfs_folio_set_fixup_dirty(fs_info, folio, page_start,
>>   					    range_end - page_start);
>>   	return filemap_dirty_folio(mapping, folio);
>=20
> [Severity: High]
> Can a failed GFP_NOWAIT allocation here cause a NULL pointer dereference
> in btrfs_folio_end_lock_bitmap() during writeback?

In this case, we can follow iomap, by using GFP_NOFS | __GFP_NOFAIL.

I know NOFAIL usage is not recommended, but at least there is already=20
the iomap example to follow.

Furthermore, with the NOFAIL here, we do not need the fallback in=20
extent_writepage() anymore.

Thanks,
Qu
