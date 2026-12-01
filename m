Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796150064;
	b=xyqGGtTzTn/GJtEMNStxJHtroQqPLqswTOcgYNC6BLaKdE52KvWweS3VFJ0FvAAIEzFs
	 /6RiITXGLbmAA3Uv46l8e4wACH865B1BCjF8TJYMOw053nLGFUB4X/HD7/NZQ/iR6+J+I
	 g95qRu14sXb3Zf8PQ77Cu1QsWY1EQJZGw27QvxQ3A/iV/1bznrv+HUYGLo6RUsjAt8M8k
	 eg36+uVsqA9gs8M1RIEWHI6UwE8DthcMwUqAiO/VkgAwHYn07t1qS7LsWb0Xvj3/C9gqF
	 PfbztIqg8Kh1mlLKNVZXSUFw8ddH0tdbE0P9RbpvD4d4XJVET5ghLcdP5tUSAyNigyg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796150064;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=7/qWYtHxYcIkKz0uVZ/ZK7bXO9ofvyVQ3OGNa4Sq4Yk=;
	b=CD2eCxFbNzqjC2zgDelOjaS5JBq8TrUFDbcx7wXIHwTbVgnwkn55XP5UMrYYXypQdJph
	 ODtGH3QhMPzTa1k29Zg4ivp4NWKYNKjj1G9Y8uaQF4zGg0KSGxGVu73x0Z2yi1Zcm40cR
	 dvLf2ujyyADu5792hDRLQmcDbV7/CRQ0QzQVrFyeJWdbqOF5YQj5Xg8izfSMhPzCDcd51
	 5xGmNOX2aezVpGXzXYsPdJSkX5fbDzSXTU6kh2/e3rS2NI57NK7K8cybjWMYo2W0YjEmv
	 1B5KoJAk8DDRIrjgLruf5io2csAxW/GmGW8vvz588tZcYOuGGmUu9vtx63/WCSIdlYw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hSX8k5pI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.178
Received: from mail-qt1-f178.google.com (mail-qt1-f178.google.com [209.85.160.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1753A606A322
	for <sashiko-reviews@lists.linux.dev>; Tue,  1 Dec 2026 18:34:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1753A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hSX8k5pI
Received: by mail-qt1-f178.google.com with SMTP id d75a77b69052e-55c7445cf85so2851cf.1
        for <sashiko-reviews@lists.linux.dev>; Tue, 01 Dec 2026 10:34:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796150063; cv=none;
        d=google.com; s=arc-20260327;
        b=aQzK11XsRtSvp1TytFsk8Qqz5RPvV8NScpaf+L0+WjJ7hPULiIuSci7csrJ0EL7tEX
         EOr6ZJ+7lJoCvJ6Hj7OFOLMkvjhx+k0W2YVbhIOreYHN4cWhQyAuEzAxfEg8fWCjpTEh
         NzYu0DQOZXppru6xDzmAgJwkiVpDskutKqhQNzylMZDAwfwkktgCPM/dRu9MQAZ2gtKW
         +bOsiIhh/CV7mPWcfWFJ2OIJ2RNSCMmWBFKdbqX1blIs5E6tMfQADVpR/HURPsnUMo0Q
         84P529ew4tjS/7DcgOBI5TGusigBOxz5bt29wR2wbAtH8WnZHjdAskEhT1FyiDmNCld9
         wWWQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=7/qWYtHxYcIkKz0uVZ/ZK7bXO9ofvyVQ3OGNa4Sq4Yk=;
        fh=jdJfVoS70Pvhmu+rXVWKGF4gxu/QBETTKJsBQ+f4+8Y=;
        b=eKoXRApesnC7g9zwSNuKSt81nRPDdWrgq4QGprm7wWL2wY1A8bN+zwgVfKQkWuCIvB
         5wJIPzgpkRJTNhV0p1XmRuYbCYwkXwQJK/mL56r01XBGyxaFbJ0ilzDaruuYPej04tvm
         8fMUDu0112DILiL2v9nYCQyrZhMWEB5gEhJ/RynyyCCRZH27zm8jZnwZQHgrxepz4Yiu
         iDFJdNH4IuO6JcU+JAEWKu73345V/+D/TZjj///445PYBsm1NQ1/NmVivtwWbrX5Kymh
         r9XvEdRiNsVR0iQAXKaJfYjKGcjC6J/4T5l+CysSyZzEJutSCl8AgRfh2/JY+vIDwgwm
         bnyQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796150063; x=1796754863; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7/qWYtHxYcIkKz0uVZ/ZK7bXO9ofvyVQ3OGNa4Sq4Yk=;
        b=hSX8k5pIA8RtkT21HMQiq7sW2+vOD+au5T5Fu5aLTs2hIbKwKWGIvWU63yWtsEA2G7
         HfQcyrHedjlU7EU/g/7Lla5HfgoiHm+4NabarxjYvQvlReGTTv+mPdRLY43Wz1yzsByJ
         lzcB9Nl/7SCzC24kmq+Cy0H5j9097GZ8sw5S6ZmbCcRX0ld4G7eB3TUpGA6cwFRAZFN9
         lxLw0J2xsydQrtauECE2bgOx7XzaPnk46z0nWc9t2tB2ZJH7jm3aIptNzUH10CiZTuYF
         KOC2mWeTUriz4Cf5ajXoNQHcW6LV4xssEfzi0gco/pji9bGtk4TncSbgAOXl0Oa7/qhn
         ArKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796150063; x=1796754863;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7/qWYtHxYcIkKz0uVZ/ZK7bXO9ofvyVQ3OGNa4Sq4Yk=;
        b=FMsvLQPDbWkZ/3doCc9XTah83zTCMdd3xfxNvY438I9HVnmvyLcUhb8I1z+OWp9BMw
         CRvDA5rt0fe8ByTOwgbtAoHfWjX0wuHWfMVubRHUWLpuic+eD0P4SN+U/fcPiKbGZEF2
         m7ofgEUywexEoek3cCyFtP7z2rmzXw8FYHlx52/keg5KzW1r4bBBais7vQNkLJYo5piF
         AqlenAZnBNlpiXocg5j9CBwZETsKu87aCMdIYg/gjJTnG4wC+kjM7xyPyP+OPikarV+/
         Awy7AUw/6dGU0F8QacurLLguX3zGnqT/Sw8M0ri+mBJYEUhcYYoDyR7leauRjMxPiF77
         YkAA==
X-Gm-Message-State: APuU4Z/hRcWDk8byQqZF4aDzDRENSSw/I7ciEMgI/vr09Umb1AQUl5GW
	3KsrD7mirmEdL+awBeTMxtujjw/6jC92iZnU9ife0bOA3TnyU1Z+GycGzU10On9J5BoB0PffnHY
	8GlK/uNaC36gWIlkCrmaBI6d4qQM5Udum015EltOkUoXylzw21UmAHZPNQbU=
X-Gm-Gg: AZFdTZePcc/+Ug4ZrrIY72s6HekjAfO/WBLj0iCF/6kWGpYOVjGGEisux+yzz7oxhS5
	fOpIKwUGRDEeSDEqesWwvXAp8iLSs5UukyTywJyBAsJt/RwfyBZ/oGu9p+8XWgGAWmPEXjKi6vh
	nIpghn70A2OhAeHYk17cVGcSBG94PcJlF/HDxrOtjssLFqp/vtBkLI7ii9hQHHXb1DwRYr06ciq
	fj2u5flkn2G/SpFRLwOegj+HvVp1sZQ44CvZuLJzRAbK6cg16j1J2lU1zLW0c0DrO6KcUeQmVYT
	IKJRFY9PR1XiB2kU8piUwUgznj27DzHDAFw2y2FOdVg5EG1pt/C8h0xoE72hsHERcIU9SHVxNAR
	sFfzgbomm18o+qTbFAmTEfhB3vecBF44WsLwksJz15UaEoHDgP4p+Ccym+sdVt5tT4B+ZXbOLMl
	0lxf44NWjtjSoYYPz5ArNk0RVooA==
X-Received: by 2002:a05:622a:2303:b0:535:84ef:2e26 with SMTP id
 d75a77b69052e-55d88ff9f2emr104377501cf.7.1796150062069; Tue, 01 Dec 2026
 10:34:22 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261130012354.1894611-1-souravpanda@google.com>
 <20261130012354.1894611-6-souravpanda@google.com> <sashiko-outbox-242330@kernel.org>
In-Reply-To: <sashiko-outbox-242330@kernel.org>
From: Sourav Panda <souravpanda@google.com>
Date: Tue, 1 Dec 2026 10:34:10 -0800
X-Gm-Features: Aa3M54qO2AtIw6rEKcvMoNp24_6HcLpRR_li3LNeB9vV3iDi8fiq7D62MFs8naY
Message-ID: <CANruzcQyDhNbeKoWigY9yTJWFzDJhSHmwbb_hffQu-Azhw3Dhg@mail.gmail.com>
Subject: Re: [RFC PATCH 5/5] selftests/dax: add devdax_discard tests
To: sashiko-reviews@lists.linux.dev
Cc: djbw@kernel.org, vishal.l.verma@intel.com, dave.jiang@intel.com, 
	alison.schofield@intel.com, pankaj.gupta.linux@gmail.com, mst@redhat.com, 
	jasowangio@gmail.com, eperezma@redhat.com, viro@zeniv.linux.org.uk, 
	brauner@kernel.org, iweiny@kernel.org, jack@suse.cz, 
	xuanzhuo@linux.alibaba.com, shuah@kernel.org, david@kernel.org, 
	nvdimm@lists.linux.dev, linux-cxl@vger.kernel.org, 
	virtualization@lists.linux.dev, linux-mm@kvack.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 5:24=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] selftests/dax: daxdev() defaults to /dev/dax0.0 without
>   operator opt-in
> --
>
> commit 1e1297c97ec7f971120dea46ce76c41dea821f58
> Author: Sourav Panda <souravpanda@google.com>
>
> selftests/dax: add devdax_discard tests
>
> This commit adds a kselftest for fallocate() hole punching and
> madvise(MADV_REMOVE) discard on device-dax instances.
>
> > diff --git a/tools/testing/selftests/dax/devdax_discard.c b/tools/testi=
ng/selftests/dax/devdax_discard.c
> > new file mode 100644
> > index 0000000000000..4fae31b186d8d
> > --- /dev/null
> > +++ b/tools/testing/selftests/dax/devdax_discard.c
> > @@ -0,0 +1,250 @@
>
> [ ... ]
>
> > +#define DEFAULT_DAXDEV       "/dev/dax0.0"
> > +#define DISCARD              (FALLOC_FL_PUNCH_HOLE | FALLOC_FL_KEEP_SI=
ZE)
> > +
> > +static const char *daxdev(void)
> > +{
> > +     const char *p =3D getenv("DAXDEV");
> > +
> > +     return p && *p ? p : DEFAULT_DAXDEV;
> > +}
>
> [Severity: Medium]
> Should daxdev() skip when DAXDEV is unset instead of defaulting to
> /dev/dax0.0?
>
> Because devdax_discard is registered in TEST_GEN_PROGS, a default kselfte=
st
> run executes it automatically, and discard_reads_zero and
> close_preserves_data overwrite and punch holes at offset 0 of /dev/dax0.0
> without saving or restoring existing persistent memory contents.  The sib=
ling
> test tools/testing/selftests/dax/dax-kmem-hotplug.sh skips unless the ope=
rator
> explicitly opts in via DAX_KMEM_TEST_DEV for this reason.
>

v1 will have this fixed

> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261130012354.18=
94611-1-souravpanda@google.com?part=3D5
