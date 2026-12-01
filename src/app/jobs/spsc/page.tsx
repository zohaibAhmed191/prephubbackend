import CommissionJobsPage, { commissionMetadata } from '@/components/CommissionJobsPage';

export const revalidate = 300;
export const generateMetadata = () => commissionMetadata('spsc');

export default function Page() {
  return <CommissionJobsPage id="spsc" />;
}
