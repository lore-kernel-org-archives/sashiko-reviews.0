Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797572704;
	b=wCb2A7DC14FeuCU/6mNEKAs5D5/YHZjXCdLuz76rSChf3OrqfdFBgF5fycLv3Dyt/yDU
	 6lANMn0+83u3Esv4Dx0UoazwW2YYWhly8XA30at8ZYzWa/moANm6CrjN/hUdH69To4fCJ
	 oQ1NyXg9DpOjeU4F9iRdGQngUVL+iXYaKZUb6lZLKnt/cMnDaj1l4pIWdfNTHE0JvJYI0
	 wAUfEdKJbbBI8zgtuinQn6y/mCLwxVQqt0YQ/6Wp9tP2Y7LDRbc6Ak88TpiLuA5ElsLPp
	 4XslZbyDUjvWNLru0wPmY7QIYuEAgmSTkTaYzfoeSn4u/nKgZvW0MbNST9/YkCogR3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797572704;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Language:Content-Type:
	 Content-Transfer-Encoding;
	bh=U4ppQTLXODdgbSbd9gfwFPltD3dIi2+Qb6CRJ0EQZSM=;
	b=1kr4VDCb5oYIB4Z/SmEFjw4NldHqn2LTUHrTvbzAt8pcu2Gv/mFohOzBEcHPjNMeD9o7
	 clRFJ+7syAbWZXwChq/RRN0Lbam2oUFqu9wGEyHXuLGlKr065oJ2tHA6DPSlsmnut52Gj
	 BuQ7DzQbz0lw9cR7WN3VIyrrNCklVIlbi4QfKb8MrL0CioqI65YD0rukGx2GwtqoQwdwN
	 6mLOffwZ2111/v4dlcPH+/2h+OYz/B5x0pysbVHiWZgp0GAIoQkg/Seu7707o9vheBxwN
	 ut/RXDkb69oyQ5tJXC6mMf5CWljAIO/oGneLfr0IVBCShBaAzfC/vqCg4f1G7fNKn9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=LrmBxodp;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34432606A31D
	for <sashiko-reviews@lists.linux.dev>; Fri, 18 Dec 2026 05:45:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34432606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=LrmBxodp
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797572703;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=U4ppQTLXODdgbSbd9gfwFPltD3dIi2+Qb6CRJ0EQZSM=;
	b=LrmBxodpHIwcEabCiQUGrBSsQL0D7/BQm/rbYQ2NwcGB6XbP6VAhiSyBf66XabkHqeBNn9
	hCH9Cr/hQZbFM4aYuI10fcL6Z5p0lYVuQa0rpcTu88+C6dhRvLrDRTZYA+c1rgixk93diI
	5ZxLAo5Eqi9YUC0UQcNaZiSQ8WDWiqM=
Received: from mail-lj1-f197.google.com (mail-lj1-f197.google.com
 [209.85.208.197]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-113-GaojEI1XNK2l2re06UCMEQ-1; Fri, 18 Dec 2026 05:45:01 +0000
X-MC-Unique: GaojEI1XNK2l2re06UCMEQ-1
X-Mimecast-MFC-AGG-ID: GaojEI1XNK2l2re06UCMEQ_1797572700
Received: by mail-lj1-f197.google.com with SMTP id 38308e7fff4ca-3b8856aa543so1327361fa.1
        for <sashiko-reviews@lists.linux.dev>; Thu, 17 Dec 2026 21:45:00 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797572699; x=1798177499;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=U4ppQTLXODdgbSbd9gfwFPltD3dIi2+Qb6CRJ0EQZSM=;
        b=RG2iMOrorzFEPp7HlloGdoO+0gsvBXFrNYNo8k0Zy4y2C/SZPlDDhRTbwqqxXMm+PZ
         NyVVla+xjUjYXLiiHi4zyl1/LGvnnHkTpGSlfruGWIKRtgqwZjKVrZHqtYsM7gDYulb8
         XAdHaASsfLEhbpCfFwb+SGzwS+lrlZn5n0AFIjwbu1P/LyxIH00R/a9ue45wsyf7C1BI
         yUBWga6eYMpYZx+tJJwsO+KWXunpuegbichQ528Y/0v/hrm4k5k08ncAnph/dcvb5kEm
         PY5YGwoy/ZQBAi4hEfapev0g5GwN7EvA51OxLeWONedTnS66NfsE8OvxtAjDp/hwqfAr
         36YQ==
X-Gm-Message-State: AB4q+uEuh2fj7aU7p0GWKX9wSTW0xW8Mv0x6APX4locJAnWgdRVwvvY7
	Kf1tuRXjO1q/ah4Zie4lHZCp2XNTfcQxzy5ZO/kbz4lGNuQsktdLD9JeIkjDFHzOZHNiY0g+aal
	MpcQk1zYYHP4xWLWgKBFVwRFIxYirL/FPvlxD6+enJkueqRZDDLpgc0a+Rs/8iqvI6cpJp2nN0y
	v5h4OcrS2BO/aXITCv3dVXfPHG41+SivG5+7/rXcYWpk2rwz4DB+nRMhI=
X-Gm-Gg: AZFdTZfBkxuK0O24NEax+aLiSR577adJnRfw8XCTSMZmzWRFYq6Z+//qRvkTTnhJvYC
	5ri3XF8O7hnR9sCJ/dr5Pmu9y8UPSfwbImjRy2DJz00wubt9B/MVvC+ryJk3W53SdwUpLxtoNZX
	N9+8i+oOFrUtC/eMzurHYc95npYv/KM+TtSWX61jc7zhnG+WI4u+ET3CdxifFAT1HBRnCbIjxVZ
	4L9MzGkdvhOhQhmhJ/FAZS/QbcAk/bcBi3uu84GcbJq6LFKyELfYPL4VrhtuoGgtqRj2cn1MlLB
	Gwa1d/fBV3j23ZttL5BIEq72jXtXPN5Omr9JYP+THInTaYUIhqw/1Km7TFFWZmjDdeIxg77Vb15
	//sfghGIlR4iV5vI9dNXy5iYe8zP3QIvkvXpsdU3XNdVhDYALW/tPnU1EARCx0UrfW+QXUQuyAB
	OKlIAYI1Dke3AebxE=
X-Received: by 2002:a05:6512:3054:b0:5c5:52d4:cee with SMTP id 2adb3069b0e04-5c5554ffe52mr1081582e87.6.1797572699372;
        Thu, 17 Dec 2026 21:44:59 -0800 (PST)
X-Received: by 2002:a05:6512:3054:b0:5c5:52d4:cee with SMTP id 2adb3069b0e04-5c5554ffe52mr1081554e87.6.1797572698777;
        Thu, 17 Dec 2026 21:44:58 -0800 (PST)
Received: from [192.168.1.86] (89-27-86-246.bb.dnainternet.fi. [89.27.86.246])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c5403f2a07sm2279580e87.28.2026.12.17.21.44.57
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 21:44:58 -0800 (PST)
Message-ID: <510f5987-2e30-4b69-8768-0b768e5e3735@redhat.com>
Date: Fri, 18 Dec 2026 07:44:57 +0200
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
Subject: Re: [PATCH v19 17/19] drm/nouveau/dmem: commit migrate_to_ram() only
 after the copy is confirmed
To: sashiko-reviews@lists.linux.dev, linux-mm@kvack.org
Cc: dri-devel@lists.freedesktop.org, intel-xe@lists.freedesktop.org,
 David Hildenbrand <david@kernel.org>, Jason Gunthorpe <jgg@nvidia.com>,
 Leon Romanovsky <leonro@nvidia.com>, Alistair Popple <apopple@nvidia.com>,
 Balbir Singh <balbirs@nvidia.com>, Zi Yan <ziy@nvidia.com>,
 Matthew Brost <matthew.brost@intel.com>,
 Andrew Morton <akpm@linux-foundation.org>, Lorenzo Stoakes <ljs@kernel.org>,
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>,
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>,
 Lyude Paul <lyude@redhat.com>, Danilo Krummrich <dakr@kernel.org>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <shuah@kernel.org>,
 Madhavan Srinivasan <maddy@linux.ibm.com>
References: <20261217044208.3464597-1-mpenttil@redhat.com>
 <20261217044208.3464597-18-mpenttil@redhat.com>
 <sashiko-outbox-276729@kernel.org>
From: =?UTF-8?Q?Mika_Penttil=C3=A4?= <mpenttil@redhat.com>
In-Reply-To: <sashiko-outbox-276729@kernel.org>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: IHOfeGeqB_ji3sRz7jp5hAmMctFCUDEbbYsNY6DEWPA_1797572700
X-Mimecast-Originator: redhat.com
Content-Language: en-US
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



On 12/18/26 06:44, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] drm/nouveau: unbounded folio and DMA leak in
>   nouveau_dmem_migrate_abort()
> --
> 
> commit 9c1168da5ddeb287b6e798d13b249b09bef4cd2e
> Author: Mika Penttilä <mpenttil@redhat.com>
> 
> drm/nouveau/dmem: commit migrate_to_ram() only after the copy is confirmed
> 
> This commit pre-allocates the migration fence, holds the copy channel lock
> across queuing the copy and emitting the fence, and waits for the fence to
> confirm the copy before committing the migration in
> nouveau_dmem_migrate_to_ram().  If the copy cannot be confirmed, it aborts
> the migration so the device-private PTE is restored.
> 
>> diff --git a/drivers/gpu/drm/nouveau/nouveau_dmem.c b/drivers/gpu/drm/nouveau/nouveau_dmem.c
>> index ec6332d7d5b3c..218e016475f07 100644
>> --- a/drivers/gpu/drm/nouveau/nouveau_dmem.c
>> +++ b/drivers/gpu/drm/nouveau/nouveau_dmem.c
> 
> [ ... ]
> 
>> +static void nouveau_dmem_migrate_abort(struct nouveau_drm *drm,
>> +				       struct migrate_vma *args)
>> +{
>> +	unsigned long i;
>> +
>> +	for (i = 0; i < args->npages; i++) {
>> +		struct page *dpage = migrate_pfn_to_page(args->dst[i]);
>> +
>> +		if (dpage) {
>> +			folio_unlock(page_folio(dpage));
>> +			args->dst[i] = 0;
>> +		}
>> +	}
>> +	NV_ERROR_ONCE(drm, "svm: copy not confirmed, migration aborted\n");
>> +}
> 
> [ ... ]
> 
>> +	/*
>> +	 * Commit the migration only once the copy is confirmed. Without a
>> +	 * fence the copy can't be confirmed: treat it as failed.
>> +	 */
>> +	fret = nouveau_fence_emit(fence);
>> +	mutex_unlock(&drm->ttm.chan_lock);
>> +	if (fret)
>> +		nouveau_fence_unref(&fence);
>> +	if (!fret)
>> +		fret = nouveau_dmem_fence_confirm(&fence);
>> +	if (fret) {
>> +		/* finalize restores the device private pte, data intact */
>> +		nouveau_dmem_migrate_abort(drm, &args);
>> +		ret = VM_FAULT_SIGBUS;
>> +	} else {
>> +		dma_unmap_page(drm->dev->dev, dma_info.dma_addr, dma_info.size,
>> +			       DMA_BIDIRECTIONAL);
>> +	}
> 
> [Severity: Medium]
> Can this leak destination folios and active DMA mappings without bound?

Deliberate and documented (see nouveau_dmem_migrate_abort()): with the
copy unconfirmed, the engine may still write the destination, so it
can't be freed or unmapped safely. It only happens with a stuck copy
engine, which needs a reset anyway, and it has never been hit in testing.


> 
> When nouveau_fence_emit() fails or nouveau_dmem_fence_confirm() times out,
> nouveau_dmem_migrate_abort() clears args->dst[] without freeing the folio
> or recording it for teardown, and dma_unmap_page() is skipped.
> 
> Because neither failure sets dmem->migrate.chan->killed, a process catching
> SIGBUS and re-faulting the restored device-private PTE can repeat this
> indefinitely, leaking up to 2 MiB of host memory and an active DMA mapping
> per fault and leaving dangling mappings on device unbind.
> 
> Could the abort path latch a failure state so later faults bail out before
> allocating new destinations, and track aborted entries for cleanup on
> device teardown?
> 

