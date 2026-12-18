Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797573131;
	b=KdbP0lgfw62h3/Mr/hJOGUfKityUGeudEhqKXrQuKGHKr6e1Gc13Ew5qWqs3KhGK4MJi
	 n5CQD3cfSKv9/eZKIjCRJPeveudRsA6HU3pJPMChI0kWv8rDJQjfXRGyrshaBMcLCQj/7
	 SaGaesMtvYYweWKgnF8MT/Pv8AmoNEy3R4rx7k00wTkA+NRH7YWKzKchrf5AmAQLm/5pJ
	 5BEeMrMeBkfS9y+e2xMZR04l2PUZJM3671RMzzf7dovTAOLQIwnnHXdoZ6H8/IV7R07SU
	 4z+ItOfP+MlP4/sHDivCvq9rWy7ctNtX2grHlCR+bZwuC7jEVqPzLXquMJDlIJfIsVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797573131;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Language:Content-Type:
	 Content-Transfer-Encoding;
	bh=aY7qOmxt1qVzdiQ7d58xUvsSfjnAxAdtfKXRxacfoFQ=;
	b=3euOJ1d2kohepaSI21LoRUGG0Ws8zEDAIzKLhlBWTGxYFfJ2BuvhmC0k6433jFZ6KIno
	 xnAlmq3gsUxZo4puRxT/oavNRGkYy6/LxW5Z1HMtk+14poPduIMHc5ra+MsqvioVz+ML7
	 pD8ORHW8YY6MqMNSB7akUpjni6aZXJQ+J7BoqJNuoqV08DhlPDe6oq5Z48h/wMpzoZnU2
	 2+RDYhZ1ZqoA1nc3APw1/j86Oy2f1qLTCLxLHhXjG3jZ/nZW4ZTIeB8ixcISNgWukRg47
	 M3OQiPKjnU+1FyzfJZ6uK1NmTGosKUbdPu2/T6JdDWnIZulXkEXOkD5JRn7Dn0Drk8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=PCPyNWh5;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01850606A32C
	for <sashiko-reviews@lists.linux.dev>; Fri, 18 Dec 2026 05:52:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01850606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=PCPyNWh5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797573129;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=aY7qOmxt1qVzdiQ7d58xUvsSfjnAxAdtfKXRxacfoFQ=;
	b=PCPyNWh5S6Xem7zOIhOLaOCsmXpfErKRqYA2c9itHPnf2vAawZTAYRQshSKmNLDXHisVUo
	TKzPtLsh8O+/o0sywUO978Wgk7I2s58c2OQG3uuQcCcAzAxWF3Kj5Gho1MjsRcXIm4iRQd
	89WGODVDWSj8B7shpqhubuhxThXTlT4=
Received: from mail-lf1-f72.google.com (mail-lf1-f72.google.com
 [209.85.167.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-563-Hb-9alV3OJ2MzZ5NyR28YA-1; Fri, 18 Dec 2026 05:52:08 +0000
X-MC-Unique: Hb-9alV3OJ2MzZ5NyR28YA-1
X-Mimecast-MFC-AGG-ID: Hb-9alV3OJ2MzZ5NyR28YA_1797573126
Received: by mail-lf1-f72.google.com with SMTP id 2adb3069b0e04-5c3a0b8a7a3so666843e87.2
        for <sashiko-reviews@lists.linux.dev>; Thu, 17 Dec 2026 21:52:07 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797573126; x=1798177926;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aY7qOmxt1qVzdiQ7d58xUvsSfjnAxAdtfKXRxacfoFQ=;
        b=pyYCZknPW0PONXtvKdkUzlS9jaz2gW5gBBTzuQcdCtoWhCkqbfk+MR8mdTa21ufR2s
         EK/jl3hzxadYGeIXIfia1r2+4/4ozLN9xkTx7N2NyZPDPPpZbvKJSrDIQop0RY4bZ+Yb
         VB0XXd6Uf1nKC/gV0EbNxKFQuQM/QCyBVfB/s+ot109i59wukJOnLaGFyR2p1X91S7m0
         K04WvJGaZJURx8hNjBA7z9TMO3GU9ATpOku8I+ykLkjT14HzDyDaLnGDTRJxCkXDV/w/
         Z89oe4fUfniY0nCBFeHY9tE9ejPzafelA/m9bQjIw21wveLUCEIvcz3uxKbNZF3XR25A
         C7Ng==
X-Gm-Message-State: AB4q+uEAU5lQVkXPY+s7d5GSd75SKiN9Fbi4AYDQyWAdY7En5zaNEf39
	GXX3fCnU+2hq7nvhdXkwhJDFiTYS710cQMNi7xNPqdAPkijINPqJX+zfbRFSo4nJsVGAG6qVsFf
	7vvsM78vsxl8DeyWqw/kHKXBbVtyH9oMwG338fV0R8VYR+BVy3D5MwYwMrzLzaSI37Vxw7xiAGN
	OLkjGIIgBRgd+e914s3+2lKVyLczLj8tcE0pcvGZUPkqiGOrzDLj0ICqc=
X-Gm-Gg: AZFdTZfcsuUm+qKpOOVh1Qasq8h1+gE/JQE1WQpvlzUa6oSrVt7tskMz1qSGY3aEEzC
	ETD4awJ+7UwiBMZ0xuSY4+js+r/Ojy+INYUbrEuFU6h7zdU3HVl4yIA35gY3KtLVO/0KzD89jIM
	Tcc/9OdSWQJYkIwJfQ1Sod1wkyHGRfaNZeD2PpSI0e4wvDZ6kdmWw+GQmhMZhMyHXpA/R4FTu/B
	R7MqxhMmLdPC+cVhbrR9LlgH81YF8Sb8H0KShtyc0jllNOFzUJ953DF1vcu21SF50o7xD7XDkCh
	OUSKsp18WgpxBFP4sng1lp3pvbgbfru57xtJWCpkP+YZeRCB/nlrXoLYpJmNSzSx3gjP7IWtCXn
	DYZLRNqW8HH3I/kWJ/sxbAPbSUMs/FhojfSXspBFaHpDtKzcXOjQ6AmOZdoT5dr2NmH1AsToaNR
	fXdV2U+P090EoagwM=
X-Received: by 2002:ac2:4f12:0:b0:5c5:4c0c:3e4b with SMTP id 2adb3069b0e04-5c55aec2447mr1148435e87.53.1797573126454;
        Thu, 17 Dec 2026 21:52:06 -0800 (PST)
X-Received: by 2002:ac2:4f12:0:b0:5c5:4c0c:3e4b with SMTP id 2adb3069b0e04-5c55aec2447mr1148406e87.53.1797573125958;
        Thu, 17 Dec 2026 21:52:05 -0800 (PST)
Received: from [192.168.1.86] (89-27-86-246.bb.dnainternet.fi. [89.27.86.246])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b9de3a15e7sm17486601fa.14.2026.12.17.21.52.04
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 21:52:05 -0800 (PST)
Message-ID: <9e62b07d-2816-4aef-a56f-c14a2839e7fa@redhat.com>
Date: Fri, 18 Dec 2026 07:52:04 +0200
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
Subject: Re: [PATCH v19 19/19] drm/nouveau/svm: add support for migrate on
 fault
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
 <20261217044208.3464597-20-mpenttil@redhat.com>
 <sashiko-outbox-276731@kernel.org>
From: =?UTF-8?Q?Mika_Penttil=C3=A4?= <mpenttil@redhat.com>
In-Reply-To: <sashiko-outbox-276731@kernel.org>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: 1-XK95hubKovBmSheZQMuYQxaHP4pXKU1E8Si86B970_1797573126
X-Mimecast-Originator: redhat.com
Content-Language: en-US
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



On 12/18/26 06:44, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] drm/nouveau/dmem: aborted fault migration hangs teardown and
>   frees chunk BO
> --
> 
> commit 3e588e5bd892baebe9cb8daef626fee46a787809
> Author: Mika Penttilä <mpenttil@redhat.com>
> 
> drm/nouveau/svm: add support for migrate on fault
> 
> This commit adds opt-in lazy migration on GPU page faults for Nouveau
> SVM, gated by the svm_migrate_on_fault module parameter.  It uses
> HMM_PFN_REQ_MIGRATE in nouveau_dmem_migrate_fault() to fault and migrate
> system memory pages to VRAM in a single walk.
> 
>> diff --git a/drivers/gpu/drm/nouveau/nouveau_dmem.c b/drivers/gpu/drm/nouveau/nouveau_dmem.c
>> index 2b92f9f896634..9f5c7f0ff06c9 100644
>> --- a/drivers/gpu/drm/nouveau/nouveau_dmem.c
>> +++ b/drivers/gpu/drm/nouveau/nouveau_dmem.c
> 
> [ ... ]
> 
>> @@ -973,11 +1145,367 @@ static void nouveau_dmem_migrate_chunk(struct nouveau_drm *drm,
> 
> [ ... ]
> 
>> +int
>> +nouveau_dmem_migrate_fault(struct nouveau_drm *drm, struct nouveau_svmm *svmm,
> 
> [ ... ]
> 
>> +		/*
>> +		 * Commit the migration only once the copy is confirmed. On abort
>> +		 * the DMA mappings stay, and here they map the sources: keep a
>> +		 * reference on each copied source folio, so a source restored by
>> +		 * finalize can't be freed while the engine may still read it.
>> +		 * The destination VRAM folios stay referenced as well, as the
>> +		 * engine may still write them: their chunk can't be torn down
>> +		 * then, so unbinding the device warns and waits. Migrate on fault
>> +		 * is turned off after this.
>> +		 */
>> +		if (fret) {
>> +			for (i = 0; i < npages; i++) {
>> +				struct page *spage = migrate_pfn_to_page(migrate.src[i]);
>> +
>> +				if (migrate.dst[i] && spage)
>> +					folio_get(page_folio(spage));
>> +			}
>> +			nouveau_dmem_migrate_abort(drm, &migrate);
>> +		}
>> +		migrate_vma_pages(&migrate);
> 
> [Severity: Medium]
> Can aborting a fault migration here free chunk->bo while the copy engine
> may still write to it, and permanently hang driver teardown?

Yes, the comment understates it. This can only happen after a fault
copy that was never confirmed, i.e. a stuck copy engine, which has
never been hit in testing; migrate on fault turns itself off after
that, and it is off by default.


> 
> When a fault migration copy cannot be confirmed (for example, a fence
> timeout), nouveau_dmem_migrate_abort() unlocks the destination VRAM folio
> and zeroes migrate.dst[i] without dropping its allocation reference.
> Because the folio is never mapped into a process page table,
> chunk->callocated and chunk->pagemap.ref stay permanently elevated.
> 
> On driver teardown or PCI unbind, nouveau_dmem_fini() calls
> nouveau_dmem_evict_chunk(), which cannot evict the unmapped folio
> (migrate_device_range() -> folio_migrate_mapping() fails with -EAGAIN due
> to the leaked reference).  nouveau_dmem_fini() then unconditionally calls
> nouveau_bo_unpin_del(&chunk->bo), releasing the backing VRAM BO despite
> the leaked destination folio, fires WARN_ON(chunk->callocated), and
> blocks forever in memunmap_pages(&chunk->pagemap) ->
> wait_for_completion(&pgmap->done).
> 
> The comment above notes that unbinding warns and waits, but
> memunmap_pages() never completes once the device-private reference is
> leaked, and chunk->bo is still unpinned and freed beforehand.
> 

