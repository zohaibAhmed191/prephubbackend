import CommissionJobsPage, { commissionMetadata } from '@/components/CommissionJobsPage';

export const revalidate = 300;
export const generateMetadata = () => commissionMetadata('bpsc');

export default function Page() {
  return <CommissionJobsPage id="bpsc" />;
}
